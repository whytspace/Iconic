local ADDON_NAME, ns = ...

-- Tag categories: an icon belongs to the category of its first picture tag (its subject). Words are tags as in
-- scripts/icon_tags.json; their synonym groups (Data/Synonyms.lua) count too when they point at one category.
ns.TAG_CATEGORIES = {
  {
    key = "armor",
    label = "Armor",
    subs = {
      {
        key = "head",
        label = "Head",
        words = "bandana blindfold bonnet circlet crown earmuffs eyepatch fedora glasses goggles hairpin hat headdress "
          .. "helm helmet hood mask monocle",
      },
      {
        key = "shoulders",
        label = "Shoulders",
        words = "pauldron shoulder shoulderpad",
      },
      {
        key = "chest",
        label = "Chest",
        words = "breastplate chainmail chest chestplate coat diving dress gown jacket robe tunic vest",
      },
      {
        key = "back",
        label = "Back",
        words = "cape cloak scarf",
      },
      {
        key = "hands",
        label = "Hands",
        words = "gauntlet glove",
      },
      {
        key = "wrists",
        label = "Wrists",
        words = "bracelet bracer",
      },
      {
        key = "waist",
        label = "Waist",
        words = "bandolier belt buckle strap",
      },
      {
        key = "legs",
        label = "Legs",
        words = "kilt legguards legplates pants sarong shorts skirt",
      },
      {
        key = "feet",
        label = "Feet",
        words = "boot sandal shoe snowshoe",
      },
      {
        key = "shirts",
        label = "Shirts & tabards",
        words = "bowtie neckerchief shirt sweater tabard",
      },
      {
        key = "other",
        label = "Other armor",
        words = "alien armor costume guardian hydra plate spiked werewolf",
      },
    },
  },
  {
    key = "weapons",
    label = "Weapons",
    subs = {
      {
        key = "swords",
        label = "Swords",
        words = "blade hilt katana sabre scimitar sword",
      },
      {
        key = "axes",
        label = "Axes",
        words = "axe cleaver decapitate weapon",
      },
      {
        key = "maces",
        label = "Maces & hammers",
        words = "club flail hammer mace mallet nunchaku scepter sledgehammer",
      },
      {
        key = "daggers",
        label = "Daggers",
        words = "dagger knife sai",
      },
      {
        key = "staves",
        label = "Staves",
        words = "staff",
      },
      {
        key = "polearms",
        label = "Polearms",
        words = "glaive halberd harpoon polearm scythe sickle spear spearhead trident warglaive",
      },
      {
        key = "ranged",
        label = "Bows & guns",
        words = "arrow arrowhead blowdart blunderbuss bola boomerang bow bullet cannon cannonball casing chakram "
          .. "chakrum crossbow firearm gun musket pistol rifle shuriken slingshot thrown",
      },
      {
        key = "wands",
        label = "Wands",
        words = "wand",
      },
      {
        key = "fist",
        label = "Fist weapons",
        words = "fist knuckles",
      },
      {
        key = "shields",
        label = "Shields",
        words = "shield",
      },
      {
        key = "offhands",
        label = "Orbs & off-hands",
        words = "offhand orb",
      },
    },
  },
  {
    key = "jewelry",
    label = "Jewelry & gems",
    subs = {
      {
        key = "rings",
        label = "Rings",
        words = "ring setting signet",
      },
      {
        key = "necklaces",
        label = "Necklaces",
        words = "amulet beads collar medallion necklace pendant talisman",
      },
      {
        key = "gems",
        label = "Gems & crystals",
        words = "amber artifact bloodstone buoy citrine crystal diamond fragment gem gemstone geode healthstone jewel "
          .. "keystone pearl prism shard spire",
      },
    },
  },
  {
    key = "consumables",
    label = "Consumables",
    subs = {
      {
        key = "potions",
        label = "Potions",
        words = "bottle container elixir ether flask gourd jug keg potion salve vial",
      },
      {
        key = "food",
        label = "Food & drink",
        words = "acorn apple bacon baguette bamboo banana banquet beer biscuit bowl bread breakfast brew brownie "
          .. "bulb bun butter cabbage cake candy canteen carrot chalice cheese cherry chocolate chowder "
          .. "cinnamon cocoa coconut cookie corn cornucopia cranberries crepe croissant cup cupcake doughnut "
          .. "drink drumstick dumpling egg feast fishcake flan flatbread flour food fried fries fruit garlic "
          .. "glass goblet grapes ham haunch honeycomb jerky kale kebab leek loaf lollipop meat melon muffin "
          .. "mug noodles nut olive onion orange parsnip peach pepper pie pitcher pizza platter plum "
          .. "pomegranate popcorn potato pretzel pudding pumpkin radish ravioli ribs rice roast roll salad "
          .. "salmon salt sandwich sausage scallion shank skewer smoothie smores sorbet soup soy spice "
          .. "springrolls squash steak steam stein stew stirfry strawberry stuffing sugar sushi sweet table "
          .. "tankard tart tartare tea teapot tempura tenders toast tomato tongue turnip watermelon waterskin "
          .. "yogurt",
      },
      {
        key = "bandages",
        label = "Bandages",
        words = "bandage medkit",
      },
    },
  },
  {
    key = "materials",
    label = "Materials",
    subs = {
      {
        key = "ore",
        label = "Ore & stone",
        words = "bar block brimstone chunk fossil ingot iron metal nugget ore platinum rock rubble slate stack stone "
          .. "weight whetstone",
      },
      {
        key = "plants",
        label = "Plants",
        words = "bark berry blossom bough bouquet bramble branch cactus clover coral dandelion flower flytrap forest "
          .. "frostweed fungus ginseng grass herb kelp leaf lichen lily log lotus marigolds mistletoe moss mushroom "
          .. "nightshade orchid petal plant pod root rose sage sapling seastalk seed spore sprout stalk stem stump "
          .. "sugarcane thistle thorn tree vine wheat wood wreath",
      },
      {
        key = "cloth",
        label = "Cloth & leather",
        words = "blanket bolt cloth fabric fur hide leather pelt scale scrap silk sinew spiderweb spool thread "
          .. "web wool yarn",
      },
      {
        key = "dust",
        label = "Dust & ink",
        words = "ash dust gunpowder ink inkwell pigment pollen powder sand warpaint",
      },
    },
  },
  {
    key = "creatures",
    label = "Creatures",
    subs = {
      {
        key = "dragons",
        label = "Dragons",
        words = "dragon dragonhawk drake proto rylak whelp wyrm wyvern",
      },
      {
        key = "beasts",
        label = "Beasts",
        words = "alpaca ape armadillo basilisk bat bear beast beaver boar bull camel capybara cat chihuahua clefthoof "
          .. "compy corgi cow deer devilsaur dinosaur direhorn dog donkey elekk elephant fawn felsaber ferret fox "
          .. "goat gorilla hare hedgehog hippo horse hound hyena jaguar kitten kodo lion lynx mammoth marmoset "
          .. "mastiff mole monkey moose mouse muskox otter owlbear ox panda pangolin panther pegasus pig piglet "
          .. "pinecone porcupine prairie prairiedog pterodactyl pterrordax rabbit raccoon ram raptor rat reindeer "
          .. "rhino saber sabertooth sheep skunk sloth squirrel stag talbuk tiger triceratops unicorn warg warp "
          .. "wolf wolverine yak yeti zebra",
      },
      {
        key = "birds",
        label = "Birds",
        words = "albatross bird chick chicken cockatrice crane crow duck duckling eagle griffon gryphon hawk "
          .. "hawkstrider hippogryph kakapo owl parrot peacock penguin phoenix raven roc seagull strider "
          .. "toucan turkey vulture woodpecker",
      },
      {
        key = "water",
        label = "Water creatures",
        words = "ammonite anglerfish axolotl clam crab eel fish frog jellyfish lobster makrura murloc naga "
          .. "nautilus octopus oyster pup seahorse seashell shark shell shrimp slug squid starfish stingray "
          .. "tentacle toad trilobite turtle",
      },
      {
        key = "insects",
        label = "Insects & critters",
        words = "bee beetle borer bug butterfly caterpillar cockroach cricket dragonfly firefly fly insect isopod "
          .. "ladybug larva leeches louse maggot mantid mantis moth pupa roach roly scarab scorpion silithid snail "
          .. "spider swarmer tarantula tick wasp worm",
      },
      {
        key = "reptiles",
        label = "Reptiles",
        words = "cobra crocodile crocolisk lizard salamander serpent snake",
      },
      {
        key = "undead",
        label = "Demons & undead",
        words = "abomination cerberus demon doomguard gargoyle ghost ghoul gravestone imp mummy reaper screaming "
          .. "skeleton skull spirit tombstone undead vampire voidwalker zombie",
      },
      {
        key = "other",
        label = "Other creatures",
        words = "beholder chimera crawler creature creeper elemental gnoll golem gronn kirin kobold mandrake maw mech "
          .. "mechanical minotaur monster moonkin naaru ogre pixiu podling quilin ragnaros ravager robot shredder snobold "
          .. "stalker swamp treant vessel warpstalker zergling",
      },
      {
        key = "mounts",
        label = "Mounts & pets",
        words = "barding chess flyer mount pet",
      },
    },
  },
  {
    key = "people",
    label = "People & body",
    words = "alchemist angel archer arm avatar beard bloody body brain chef children clones draenei druid dwarf ear "
      .. "elf eye eyeball face figure foot gnome goblin gruntling guts hand handshake head heart hooded human humanoid "
      .. "hunter intestine jump kick king knight leg lips mage man meditation monk mouth muscle necromancer nerves "
      .. "orc organ paladin pandaren person pharaoh pilgrim pirate portrait priest queen rider rogue sentinel "
      .. "shaman silhouette soldiers squire stomach tauren thumbs trio troll tumor valkyr viking walrus warlock "
      .. "warrior witch woman worgen",
  },
  {
    key = "parts",
    label = "Animal parts",
    words = "antler beak bone carapace chitin claw fang feather fin gland hoof horn husk jaw paw rib spine spinneret "
      .. "stinger tail tooth tusk wing",
  },
  {
    key = "magic",
    label = "Magic & effects",
    words = "acid air arc arcane backdraft beam blackhole blast blob blood breath bubble burst cloud cocoon comet "
      .. "constellation core crack dome drop earth earthquake eclipse ember energy essence explosion fire fireball "
      .. "flame flare frost frostbolt galaxy glacier glowing glyph gold ground halo hoop hunting ice icicles inferno karma "
      .. "lasso lava life light lightning magic maim meteor missile mist molten moon night nova oil ooze overcharge "
      .. "particles planet portal quicksand rain ray rift ripple rockfall rune sandstorm shadow sigil slam slash slime "
      .. "smoke snow snowball snowflake spark sparkle sphere spike spiral splash splinter star storm streak sun "
      .. "sunburst swirl swoosh teleport tendril tornado vein void volcano vortex water wave whirlpool whirlwind wind "
      .. "wisp wrap",
  },
  {
    key = "paper",
    label = "Books & paper",
    words = "blueprint book card clipboard contract deck envelope ledger letter map math note paper papyrus parchment "
      .. "poster quill scroll sketch stele tablet ticket tome wrapping",
  },
  {
    key = "bags",
    label = "Bags & containers",
    words = "backpack bag barrel basket birdcage box bucket cage canister cracker crate drawer gift jar "
      .. "lockbox lunchbox pack package pail pouch present quiver sack tinderbox treasure urn vase",
  },
  {
    key = "tools",
    label = "Tools & objects",
    words = "airship altar anchor anvil bait ball balloon basketball battery bed bedroll bell bellows binoculars "
      .. "birdhouse board boat bobber bomb boombox branding brazier broom brush button camera campfire candelabra "
      .. "candle cane carpet carrier cart catapult cauldron chain chair chandelier chessboard chime chisel chopper "
      .. "clamp clock cogwheel coil collector comb communicator compass computer cube cylinder device dice discoball "
      .. "distiller doll donut doorknocker dreamcatcher drill drone drum dumbbell dummy dynamite emitter engine fan "
      .. "figurine file film firecracker fishing flamethrower flute flying football fork frame gadget gameboard gate "
      .. "gear giant gizmo glider globe gondola gong grenade grill grindstone guitar gyrocopter handle harness harp "
      .. "hearthstone helicopter hobby hoe hook horseshoe hourglass hovercraft idol incense injector kettle key "
      .. "keychain kite ladder lantern leash lens lightbulb loveseat lure machine magnet magnifier magnifying manacles "
      .. "matchbook mine mirror module mortar motorcycle multitool musicbox needle net noose oilcan oven paintbrush "
      .. "pan partition pedestal pickaxe pillar pillow pipe pitchfork pocketwatch popper pot power puzzlebox raft rake "
      .. "razor remote rocket rod roller rolling room rope rug saddle saw sawblade scarecrow scissors scope screw "
      .. "screwdriver searchlight sextant sharpening ship shovel siege skiff sled sleigh snowman soccer spanner "
      .. "speaker spoon sprayer spring spyglass stabilizer statue statuette steamer still stirrup stopwatch submarine "
      .. "sundial surfboard syringe tank telescope tent tesla throne thumbtack tiki tongs tool toolbox torch totem "
      .. "train trap triangle trigger trinket trophy trowel trumpet tube turret umbrella vehicle vending voodoo wagon "
      .. "wall watch watering wheel whip whistle windchimes windmill wire wok wrench zeppelin",
  },
  {
    key = "places",
    label = "Places & buildings",
    words = "archway arena aurora battleground bridge building canyon castle cave cavern city cliff desert door "
      .. "doorway dungeon fireplace forge fortress fountain gazebo hall hill house hut iceberg island jungle lake "
      .. "landscape lighthouse monolith mountain obelisk pagoda palace pyramid river roof ruins sandcastle shrine "
      .. "stairs storehouse temple tomb tower underwater village watchtower waterfall",
  },
  {
    key = "symbols",
    label = "Symbols",
    words = "alliance badge banner checkmark chevron chip circle coin crescent crest cross crosshair dark disc dna "
      .. "emblem exclamation filigree flag hexagon hieroglyph horde insignia knot logo mark medal minus mosaic number "
      .. "pattern pawprint pennant pin plus puzzle question rainbow ribbon seal sign speech symbol tapestry target "
      .. "thumbsdown thumbsup world xp yin zzz",
  },
}
