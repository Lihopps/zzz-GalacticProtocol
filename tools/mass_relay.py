"""
Générateur de relais cosmodésique (Mass Effect) pour Blender.

Ce script se lance de 4 façons :

1) Depuis un terminal, avec Python normal (il retrouve Blender et se relance dedans) :
       python mass_relay.py
       python mass_relay.py --output relay.blend --sprites 64 --size 512 --glb --open
       python mass_relay.py --blender "C:/Program Files/Blender Foundation/Blender 4.2/blender.exe"

2) Directement avec Blender en ligne de commande :
       blender --background --python mass_relay.py -- --output relay.blend

3) Depuis l'éditeur de texte de Blender : ouvrir le fichier, "Run Script".
   Un panneau "Mass Relay" apparaît dans la vue 3D (touche N) avec le bouton
   "Générer le relais" (aussi dans Add > Mass Relay, ou via F3).

4) Comme add-on : Edit > Preferences > Add-ons > Install from disk.

Options :
    --output PATH   .blend à sauvegarder (défaut : mass_relay.blend)
    --sprites N     rend N images PNG transparentes (spritesheet Factorio)
    --size PX       taille des sprites (défaut 512)
    --glb           exporte aussi un .glb
    --open          (lanceur) ouvre le .blend dans Blender une fois généré
    --blender PATH  (lanceur) chemin de l'exécutable Blender

Convention : l'axe du relais est Z, l'anneau est dans le plan XY.
"""
import sys
import os
import math
import argparse

try:
    import bpy
    from mathutils import Vector
except ImportError:  # lancé hors de Blender -> mode lanceur
    bpy = None

bl_info = {
    "name": "Mass Relay Generator",
    "author": "Factorio space mod",
    "version": (1, 1, 0),
    "blender": (3, 6, 0),
    "location": "View3D > Sidebar > Mass Relay",
    "description": "Génère un relais cosmodésique (Mass Effect)",
    "category": "Add Mesh",
}

# ----------------------------------------------------------------------------
# Paramètres de forme (modifiables, ou via la boîte de dialogue dans Blender)
# ----------------------------------------------------------------------------
SPINE_LENGTH = 14.0      # longueur du fût central (cylindre)
SPINE_RADIUS = 1.1
TIP_LENGTH = 6.0         # longueur des pointes coniques
RING_RADIUS = 12.0       # rayon moyen de l'anneau extérieur
RING_SEGMENTS = 32       # nombre de blocs de l'anneau segmenté
ARM_COUNT = 3            # bras par côté
ARM_REACH = 15.0         # hauteur Z atteinte par les bras
ARM_TIP_RADIUS = 1.8     # rayon où les bras se referment vers la pointe
SPOKES = 6
ANIM_FRAMES = 240        # durée de la rotation de l'anneau (boucle)

BLUE = (0.10, 0.55, 1.0, 1.0)
CYAN = (0.35, 0.95, 1.0, 1.0)


def apply_params(**kw):
    """Met à jour les constantes de forme (noms en minuscules)."""
    g = globals()
    for key, value in kw.items():
        name = key.upper()
        if name in g and value is not None:
            g[name] = value


# ----------------------------------------------------------------------------
# Arguments communs (CLI Blender + lanceur)
# ----------------------------------------------------------------------------
def build_parser():
    p = argparse.ArgumentParser(description="Génère un relais cosmodésique dans Blender")
    p.add_argument("--output", default="mass_relay.blend")
    p.add_argument("--sprites", type=int, default=0)
    p.add_argument("--size", type=int, default=512)
    p.add_argument("--glb", action="store_true")
    p.add_argument("--open", action="store_true", help="(lanceur) ouvre le .blend ensuite")
    p.add_argument("--blender", default=None, help="(lanceur) chemin de blender")
    return p


# ============================================================================
# MODE 1 : LANCEUR (python mass_relay.py, hors de Blender)
# ============================================================================
def find_blender(hint=None):
    import shutil
    import platform
    import glob

    candidates = [hint, os.environ.get("BLENDER_PATH"), shutil.which("blender")]
    system = platform.system()
    if system == "Windows":
        for pattern in (r"C:\Program Files\Blender Foundation\Blender *\blender.exe",
                        r"C:\Program Files (x86)\Blender Foundation\Blender *\blender.exe"):
            candidates += sorted(glob.glob(pattern), reverse=True)
    elif system == "Darwin":
        candidates.append("/Applications/Blender.app/Contents/MacOS/Blender")
    else:
        candidates += ["/usr/bin/blender", "/usr/local/bin/blender", "/snap/bin/blender"]

    for c in candidates:
        if c and os.path.isfile(c):
            return c
    return None


def launcher():
    import subprocess

    args, _ = build_parser().parse_known_args()
    blender = find_blender(args.blender)
    if not blender:
        sys.exit("Blender introuvable. Indique son chemin avec --blender ou la "
                 "variable d'environnement BLENDER_PATH.")

    out = os.path.abspath(args.output)
    cmd = [blender, "--background", "--python", os.path.abspath(__file__), "--",
           "--output", out, "--sprites", str(args.sprites), "--size", str(args.size)]
    if args.glb:
        cmd.append("--glb")

    print("[launcher] " + " ".join(cmd))
    result = subprocess.run(cmd)
    if result.returncode != 0:
        sys.exit(result.returncode)

    print(f"[launcher] Terminé : {out}")
    if args.open:
        subprocess.Popen([blender, out])


# ============================================================================
# CODE BLENDER
# ============================================================================
if bpy is not None:

    # ------------------------------------------------------------------------
    # Utilitaires
    # ------------------------------------------------------------------------
    def clear_scene():
        for obj in list(bpy.data.objects):
            bpy.data.objects.remove(obj, do_unlink=True)
        for coll in (bpy.data.meshes, bpy.data.curves, bpy.data.materials,
                     bpy.data.lights, bpy.data.cameras, bpy.data.worlds):
            for item in list(coll):
                if item.users == 0:
                    coll.remove(item)

    def make_metal(name, color=(0.06, 0.07, 0.09, 1.0), metallic=0.9, rough=0.35):
        mat = bpy.data.materials.new(name)
        mat.use_nodes = True
        bsdf = mat.node_tree.nodes["Principled BSDF"]
        bsdf.inputs["Base Color"].default_value = color
        bsdf.inputs["Metallic"].default_value = metallic
        bsdf.inputs["Roughness"].default_value = rough
        return mat

    def make_glow(name, color=BLUE, strength=8.0):
        mat = bpy.data.materials.new(name)
        mat.use_nodes = True
        bsdf = mat.node_tree.nodes["Principled BSDF"]
        bsdf.inputs["Base Color"].default_value = color
        # Blender 4.x : "Emission Color" ; 3.x : "Emission"
        emi = bsdf.inputs.get("Emission Color") or bsdf.inputs.get("Emission")
        emi.default_value = color
        bsdf.inputs["Emission Strength"].default_value = strength
        return mat

    def assign(obj, mat):
        obj.data.materials.clear()
        obj.data.materials.append(mat)

    def shade_smooth(obj):
        for p in obj.data.polygons:
            p.use_smooth = True

    def active():
        return bpy.context.active_object

    def cylinder_between(p1, p2, radius, mat, name="Spoke"):
        p1, p2 = Vector(p1), Vector(p2)
        direction = p2 - p1
        bpy.ops.mesh.primitive_cylinder_add(
            radius=radius, depth=direction.length, vertices=16,
            location=(p1 + p2) / 2)
        obj = active()
        obj.name = name
        obj.rotation_mode = 'QUATERNION'
        obj.rotation_quaternion = Vector((0, 0, 1)).rotation_difference(direction)
        assign(obj, mat)
        shade_smooth(obj)
        return obj

    # ------------------------------------------------------------------------
    # Construction des pièces
    # ------------------------------------------------------------------------
    def build_spine(root, metal, glow):
        parts = []

        bpy.ops.mesh.primitive_cylinder_add(
            radius=SPINE_RADIUS, depth=SPINE_LENGTH, vertices=48)
        core = active(); core.name = "Spine_Core"
        assign(core, metal); shade_smooth(core); parts.append(core)

        for sign in (1, -1):
            z = sign * (SPINE_LENGTH / 2 + TIP_LENGTH / 2)
            bpy.ops.mesh.primitive_cone_add(
                radius1=SPINE_RADIUS, radius2=0.12, depth=TIP_LENGTH,
                vertices=48, location=(0, 0, z))
            tip = active(); tip.name = f"Spine_Tip_{'N' if sign > 0 else 'S'}"
            if sign < 0:
                tip.rotation_euler = (math.pi, 0, 0)
            assign(tip, metal); shade_smooth(tip); parts.append(tip)

            bpy.ops.mesh.primitive_uv_sphere_add(
                radius=0.45,
                location=(0, 0, sign * (SPINE_LENGTH / 2 + TIP_LENGTH + 0.1)))
            orb = active(); orb.name = f"Emitter_{'N' if sign > 0 else 'S'}"
            assign(orb, glow); shade_smooth(orb); parts.append(orb)

        for k, z in enumerate((-4.5, -2.5, 2.5, 4.5)):
            bpy.ops.mesh.primitive_torus_add(
                major_radius=SPINE_RADIUS + 0.05, minor_radius=0.12,
                major_segments=48, minor_segments=12, location=(0, 0, z))
            band = active(); band.name = f"Spine_Band_{k}"
            assign(band, glow); shade_smooth(band); parts.append(band)

        for o in parts:
            o.parent = root

    def build_outer_ring(ring_pivot, metal, glow):
        """Anneau segmenté, tourne autour de Z."""
        seg_angle = 2 * math.pi / RING_SEGMENTS
        tangential = 2 * math.pi * RING_RADIUS / RING_SEGMENTS * 0.88
        for i in range(RING_SEGMENTS):
            a = i * seg_angle
            thick = 1.6 if i % 2 == 0 else 1.1
            height = 1.4 if i % 4 == 0 else 0.9
            loc = (RING_RADIUS * math.cos(a), RING_RADIUS * math.sin(a), 0)

            bpy.ops.mesh.primitive_cube_add(size=2, location=loc)
            seg = active(); seg.name = f"Ring_Seg_{i:02d}"
            seg.scale = (thick / 2, tangential / 2, height / 2)
            seg.rotation_euler = (0, 0, a)
            assign(seg, metal)
            seg.parent = ring_pivot

            if i % 2 == 0:
                bpy.ops.mesh.primitive_cube_add(size=2, location=loc)
                led = active(); led.name = f"Ring_LED_{i:02d}"
                led.scale = (thick / 2 + 0.03, tangential / 2 * 0.6, 0.06)
                led.rotation_euler = (0, 0, a)
                assign(led, glow)
                led.parent = ring_pivot

        for dz in (-0.55, 0.55):
            bpy.ops.mesh.primitive_torus_add(
                major_radius=RING_RADIUS, minor_radius=0.1,
                major_segments=128, minor_segments=8, location=(0, 0, dz))
            rail = active(); rail.name = "Ring_Rail"
            assign(rail, glow); shade_smooth(rail)
            rail.parent = ring_pivot

    def build_inner_ring(ring_pivot, metal, glow):
        """Anneau intérieur lumineux + rayons vers le fût."""
        inner_r = RING_RADIUS * 0.55
        bpy.ops.mesh.primitive_torus_add(
            major_radius=inner_r, minor_radius=0.25,
            major_segments=96, minor_segments=16)
        ring = active(); ring.name = "Inner_Ring"
        assign(ring, glow); shade_smooth(ring)
        ring.parent = ring_pivot

        for i in range(SPOKES):
            a = i * 2 * math.pi / SPOKES
            p_in = (SPINE_RADIUS * math.cos(a), SPINE_RADIUS * math.sin(a), 0)
            p_mid = (inner_r * math.cos(a), inner_r * math.sin(a), 0)
            p_out = ((RING_RADIUS - 0.8) * math.cos(a), (RING_RADIUS - 0.8) * math.sin(a), 0)
            s1 = cylinder_between(p_in, p_mid, 0.18, metal, f"Spoke_In_{i}")
            s2 = cylinder_between(p_mid, p_out, 0.28, metal, f"Spoke_Out_{i}")
            s1.parent = ring_pivot
            s2.parent = ring_pivot

    def build_arms(root, metal, glow):
        """Grands bras courbes partant de l'anneau et se refermant vers les pointes."""
        steps = 24
        for side in (1, -1):
            for k in range(ARM_COUNT):
                theta = k * 2 * math.pi / ARM_COUNT + (0 if side > 0 else math.pi / ARM_COUNT)

                cu = bpy.data.curves.new(f"Arm_{'N' if side > 0 else 'S'}_{k}", 'CURVE')
                cu.dimensions = '3D'
                cu.bevel_depth = 0.38
                cu.bevel_resolution = 4
                cu.use_fill_caps = True
                spline = cu.splines.new('POLY')
                spline.points.add(steps)

                p0 = Vector((RING_RADIUS + 0.4, 0.0))
                p1 = Vector((RING_RADIUS * 0.95, ARM_REACH * 0.75))
                p2 = Vector((ARM_TIP_RADIUS, ARM_REACH))
                for s in range(steps + 1):
                    t = s / steps
                    pt = (1 - t) ** 2 * p0 + 2 * (1 - t) * t * p1 + t ** 2 * p2
                    spline.points[s].co = (pt.x * math.cos(theta),
                                           pt.x * math.sin(theta),
                                           side * pt.y, 1.0)

                obj = bpy.data.objects.new(cu.name, cu)
                bpy.context.collection.objects.link(obj)
                obj.data.materials.append(metal)
                obj.parent = root

                cu2 = cu.copy()
                cu2.bevel_depth = 0.1
                cu2.materials.clear()
                cu2.materials.append(glow)
                obj2 = bpy.data.objects.new(cu.name + "_glow", cu2)
                bpy.context.collection.objects.link(obj2)
                obj2.parent = root

    def build_core_glow(root, glow):
        bpy.ops.mesh.primitive_uv_sphere_add(radius=SPINE_RADIUS * 1.15)
        core = active(); core.name = "Core_Glow"
        core.scale = (1, 1, 0.25)
        assign(core, glow); shade_smooth(core)
        core.parent = root

    # ------------------------------------------------------------------------
    # Scène : animation, lumières, caméra
    # ------------------------------------------------------------------------
    def animate_rotation(scene, pivot):
        prefs = bpy.context.preferences.edit
        previous = prefs.keyframe_new_interpolation_type
        prefs.keyframe_new_interpolation_type = 'LINEAR'
        try:
            pivot.rotation_euler = (0, 0, 0)
            pivot.keyframe_insert("rotation_euler", index=2, frame=1)
            pivot.rotation_euler = (0, 0, math.radians(360))
            pivot.keyframe_insert("rotation_euler", index=2, frame=ANIM_FRAMES + 1)
        finally:
            prefs.keyframe_new_interpolation_type = previous
        scene.frame_start = 1
        scene.frame_end = ANIM_FRAMES

    def setup_scene(scene):
        world = bpy.data.worlds.new("Space")
        world.use_nodes = True
        bg = world.node_tree.nodes["Background"]
        bg.inputs["Color"].default_value = (0.002, 0.003, 0.008, 1)
        bg.inputs["Strength"].default_value = 1.0
        scene.world = world

        sun = bpy.data.lights.new("Sun", 'SUN'); sun.energy = 4.0
        sun_o = bpy.data.objects.new("Sun", sun)
        sun_o.rotation_euler = (math.radians(50), math.radians(10), math.radians(35))
        scene.collection.objects.link(sun_o)

        fill = bpy.data.lights.new("Fill", 'AREA'); fill.energy = 4000
        fill.color = (0.5, 0.7, 1.0); fill.size = 20
        fill_o = bpy.data.objects.new("Fill", fill)
        fill_o.location = (-25, -25, 10)
        fill_o.rotation_euler = (math.radians(70), 0, math.radians(-45))
        scene.collection.objects.link(fill_o)

        cam = bpy.data.cameras.new("Camera")
        cam.lens = 50
        cam.clip_end = 500
        cam_o = bpy.data.objects.new("Camera", cam)
        cam_o.location = (0, -55, 22)
        scene.collection.objects.link(cam_o)
        target = bpy.data.objects.new("CamTarget", None)
        scene.collection.objects.link(target)
        track = cam_o.constraints.new('TRACK_TO')
        track.target = target
        track.track_axis = 'TRACK_NEGATIVE_Z'
        track.up_axis = 'UP_Y'
        scene.camera = cam_o

        try:
            scene.render.engine = 'BLENDER_EEVEE_NEXT'
        except TypeError:
            scene.render.engine = 'BLENDER_EEVEE'
        scene.render.resolution_x = 1280
        scene.render.resolution_y = 720
        scene.view_settings.view_transform = 'Standard'
        return cam_o

    def render_sprites(scene, cam_o, ring_pivot, count, size, out_dir):
        """Rend `count` PNG transparents avec l'anneau en rotation (pour Factorio)."""
        os.makedirs(out_dir, exist_ok=True)
        scene.render.film_transparent = True
        scene.render.image_settings.file_format = 'PNG'
        scene.render.image_settings.color_mode = 'RGBA'
        scene.render.resolution_x = size
        scene.render.resolution_y = size
        scene.render.resolution_percentage = 100
        cam_o.data.type = 'ORTHO'
        cam_o.data.ortho_scale = 2 * (SPINE_LENGTH / 2 + TIP_LENGTH + 4)
        cam_o.location = (0, -80, 30)

        ring_pivot.animation_data_clear()
        for i in range(count):
            # une rotation d'un pas de segment boucle visuellement
            ring_pivot.rotation_euler = (0, 0, 2 * math.pi * i / count / RING_SEGMENTS)
            scene.render.filepath = os.path.join(out_dir, f"relay_{i:03d}.png")
            bpy.ops.render.render(write_still=True)
        print(f"[mass_relay] {count} sprites écrits dans {out_dir}")

    # ------------------------------------------------------------------------
    # Génération (point d'entrée commun CLI / panneau)
    # ------------------------------------------------------------------------
    def generate(output="", sprites=0, size=512, glb=False):
        """Construit le relais dans la scène courante. Retourne le chemin du .blend (ou '')."""
        scene = bpy.context.scene
        clear_scene()

        metal = make_metal("Relay_Metal")
        metal_light = make_metal("Relay_Metal_Light", (0.18, 0.2, 0.25, 1.0), 0.8, 0.45)
        glow = make_glow("Relay_Glow", BLUE, 10.0)
        glow_hot = make_glow("Relay_Glow_Hot", CYAN, 20.0)

        root = bpy.data.objects.new("MassRelay", None)
        scene.collection.objects.link(root)
        ring_pivot = bpy.data.objects.new("RingPivot", None)
        scene.collection.objects.link(ring_pivot)
        ring_pivot.parent = root

        build_spine(root, metal, glow_hot)
        build_outer_ring(ring_pivot, metal_light, glow)
        build_inner_ring(ring_pivot, metal, glow)
        build_arms(root, metal, glow)
        build_core_glow(root, glow_hot)

        animate_rotation(scene, ring_pivot)
        cam_o = setup_scene(scene)

        out = ""
        if output:
            out = os.path.abspath(bpy.path.abspath(output))
            os.makedirs(os.path.dirname(out) or ".", exist_ok=True)
            bpy.ops.wm.save_as_mainfile(filepath=out)
            print(f"[mass_relay] .blend sauvegardé : {out}")

            if glb:
                glb_path = os.path.splitext(out)[0] + ".glb"
                bpy.ops.export_scene.gltf(filepath=glb_path)
                print(f"[mass_relay] glb exporté : {glb_path}")

        if sprites > 0:
            base = os.path.splitext(out)[0] if out else os.path.join(
                os.path.expanduser("~"), "mass_relay")
            render_sprites(scene, cam_o, ring_pivot, sprites, size, base + "_sprites")
        return out

    # ------------------------------------------------------------------------
    # MODE 2 : CLI Blender (blender --background --python mass_relay.py -- ...)
    # ------------------------------------------------------------------------
    def cli_main():
        argv = sys.argv
        argv = argv[argv.index("--") + 1:] if "--" in argv else []
        args, _ = build_parser().parse_known_args(argv)
        bpy.ops.wm.read_factory_settings(use_empty=True)
        generate(output=args.output, sprites=args.sprites, size=args.size, glb=args.glb)

    # ------------------------------------------------------------------------
    # MODE 3/4 : interface Blender (opérateur + panneau + menu Add)
    # ------------------------------------------------------------------------
    class MASSRELAY_OT_generate(bpy.types.Operator):
        bl_idname = "object.generate_mass_relay"
        bl_label = "Générer le relais cosmodésique"
        bl_options = {'REGISTER', 'UNDO'}

        ring_radius: bpy.props.FloatProperty(name="Rayon de l'anneau", default=12.0, min=4.0, max=50.0)
        ring_segments: bpy.props.IntProperty(name="Segments de l'anneau", default=32, min=8, max=96)
        arm_count: bpy.props.IntProperty(name="Bras par côté", default=3, min=1, max=8)
        arm_reach: bpy.props.FloatProperty(name="Portée des bras", default=15.0, min=5.0, max=40.0)
        spokes: bpy.props.IntProperty(name="Rayons", default=6, min=2, max=16)
        anim_frames: bpy.props.IntProperty(name="Frames d'animation", default=240, min=24, max=2000)
        output: bpy.props.StringProperty(
            name="Sauvegarder en .blend", subtype='FILE_PATH', default="",
            description="Laisser vide pour ne pas sauvegarder")
        sprites: bpy.props.IntProperty(
            name="Sprites Factorio", default=0, min=0, max=256,
            description="Nombre d'images PNG à rendre (0 = aucune)")
        size: bpy.props.IntProperty(name="Taille des sprites", default=512, min=64, max=4096)

        def invoke(self, context, event):
            return context.window_manager.invoke_props_dialog(self, width=380)

        def execute(self, context):
            apply_params(ring_radius=self.ring_radius, ring_segments=self.ring_segments,
                         arm_count=self.arm_count, arm_reach=self.arm_reach,
                         spokes=self.spokes, anim_frames=self.anim_frames)
            generate(output=self.output, sprites=self.sprites, size=self.size)
            self.report({'INFO'}, "Relais cosmodésique généré")
            return {'FINISHED'}

    class MASSRELAY_PT_panel(bpy.types.Panel):
        bl_label = "Mass Relay"
        bl_idname = "MASSRELAY_PT_panel"
        bl_space_type = 'VIEW_3D'
        bl_region_type = 'UI'
        bl_category = "Mass Relay"

        def draw(self, context):
            col = self.layout.column(align=True)
            col.label(text="Remplace la scène actuelle", icon='INFO')
            col.operator(MASSRELAY_OT_generate.bl_idname, icon='PLAY')

    def _menu_add(self, context):
        self.layout.operator(MASSRELAY_OT_generate.bl_idname,
                             text="Mass Relay", icon='MESH_TORUS')

    _CLASSES = (MASSRELAY_OT_generate, MASSRELAY_PT_panel)

    def register():
        for cls in _CLASSES:
            try:
                bpy.utils.unregister_class(cls)  # relance depuis l'éditeur de texte
            except RuntimeError:
                pass
            bpy.utils.register_class(cls)
        try:
            bpy.types.VIEW3D_MT_add.remove(_menu_add)
        except Exception:
            pass
        bpy.types.VIEW3D_MT_add.append(_menu_add)

    def unregister():
        try:
            bpy.types.VIEW3D_MT_add.remove(_menu_add)
        except Exception:
            pass
        for cls in reversed(_CLASSES):
            bpy.utils.unregister_class(cls)


# ----------------------------------------------------------------------------
# Point d'entrée
# ----------------------------------------------------------------------------
if __name__ == "__main__":
    if bpy is None:
        launcher()
    elif bpy.app.background:
        cli_main()
    else:
        register()
        print("[mass_relay] Panneau enregistré : vue 3D > touche N > onglet 'Mass Relay'")
