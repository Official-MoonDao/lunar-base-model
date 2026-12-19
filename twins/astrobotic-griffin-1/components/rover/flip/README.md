# FLIP component bundle

The FLIP vehicle is `../../../vehicles/flip.usda`, used by the visual,
surface-operations and CAD driving scenes. This directory holds its CAD layers
and Modelica sources; it is a component bundle, not a separately registered Twin.

- `FLIP_visual_Body.usda` and `FLIP_visual_FL|FR|RL|RR.usdc`: the CAD visual
  layers, referenced unchanged by the vehicle.
- `models/FlipManualSteering.mo`, `models/FlipPanelController.mo`: manual
  differential steering and the solar-panel hinge controller.
- `flip_metal_imager.usda`: the mounted METAL imager payload.

Each physical wheel carries one rolling `CADVisuals` child. The FLIP vehicle
deactivates the catalogue wheel render groups, drive cradles, slide guides,
aft service pack and radio pedestal. The CAD assembly defines the exterior. Keep the
radio electronics, wheel carriers, joints and tire properties in the physical
assembly. The panel backing, frame and cells travel together under
`SolarMechanism/CADVisuals`.

`GriffinPresentationStudy::SocialFinish` owns the artistic material values.
Use `tools/social_surface_finish.rhai` on the open vehicle document.
`materials_plan(doc)` creates the materials or refreshes both the WESL and
preview inputs. `component_plan(doc, group)` binds CAD surfaces by part name.
Apply the plan through `ApplyUsdOps` at the returned generation and save the
vehicle document. The CAD layers and engineering properties stay unchanged.

The vehicle composes the catalogue skid rover with a physical wheel drivetrain,
suspension sliders, motor/gearbox/shaft network and panel hinge/controller. It
selects finite battery power and carries its own thermal network with explicit
motor, gearbox, bearing, brake, tire and contact boundaries and a 250 K radiator
sink. A photovoltaic component is mounted on the moving panel body, with its own
environment probe and a connection to the battery bus. Electrical components add
no mechanical mass over the CAD budget. Battery energy (6.22 kWh) and the rounded
solar peak (270 W) match Astrolab's public power post; the 28 V bus, panel
area/efficiency and conversion behavior are study assumptions.

Mount: the rover root is 0.70 m above Griffin's 2.119999885559082 m deck datum,
at the mission's 172.483-degree lander/rover heading. The payload fixed joint is
the release interface; its rover anchor is `(0, -0.7, 0)`.

The read-only mount gate runs through `RunRhai`: evaluate
`scenarios/tests/griffin_flip_mount.rhai` and call
`verify(doc_id, "/Griffin1SurfaceOps")` on the open mission document. It checks
deck seating, adapter alignment, the panel hinge, drivetrain attachment and
exactly one CAD render root per wheel. Run `Verify_FLIPMotion` for motion and
`Verify_GriffinSurfaceOperations` for landing, restrained descent and drive-off.
