/// Work an ingredient needs before cooking starts, such as chopping an
/// onion or rinsing canned beans. The recipe page lists these as prep.
enum PrepAction() {
  /// Chop into pieces.
  chop,

  /// Cut into small even cubes.
  dice,

  /// Chop very finely.
  mince,

  /// Cut into slices.
  slice,

  /// Cut into cubes.
  cube,

  /// Cut into thin matchsticks.
  julienne,

  /// Cut in half.
  halve,

  /// Cut into quarters.
  quarter,

  /// Cut, as in "cut into 1-inch pieces" or "lemon wedges".
  cut,

  /// Tear by hand.
  tear,

  /// Shred, by hand or on a grater.
  shred,

  /// Grate.
  grate,

  /// Shave into thin ribbons.
  shave,

  /// Spiralize into noodles.
  spiralize,

  /// Grate off the zest.
  zest,

  /// Squeeze out the juice.
  juice,

  /// Peel, or take off skins or shells.
  peel,

  /// Cut out the core.
  core,

  /// Take out the seeds.
  seed,

  /// Take out the pits.
  pit,

  /// Pull off the stems.
  stem,

  /// Trim off ends or tough parts.
  trim,

  /// Take out the vein from shrimp.
  devein,

  /// Crush.
  crush,

  /// Smash with the flat of a knife.
  smash,

  /// Mash.
  mash,

  /// Press out water, as with tofu.
  press,

  /// Grind, as nuts or whole spices.
  grind,

  /// Rinse or wash.
  rinse,

  /// Drain.
  drain,

  /// Strain.
  strain,

  /// Pat dry.
  patDry,

  /// Beat or whisk, as eggs.
  beat,

  /// Separate eggs.
  separate,

  /// Melt.
  melt,

  /// Soften, as butter.
  soften,

  /// Bring to room temperature.
  roomTemperature,

  /// Thaw.
  thaw,

  /// Soak.
  soak,

  /// Toast.
  toast,

  /// Cook ahead, as rice or pasta used cooked.
  cook,
}
