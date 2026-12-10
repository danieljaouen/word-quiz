defmodule WordQuiz.Words do
  @all [
    %{
      word: "a fortiori",
      definition: "all the more certainly; used to indicate a stronger conclusion",
      pos: :adverb
    },
    %{word: "abeyance", definition: "a temporary state of inactivity or suspension", pos: :noun},
    %{
      word: "accroach",
      definition: "to claim or take for oneself without right; to arrogate",
      pos: :verb
    },
    %{
      word: "aeolian harp",
      definition:
        "a box-shaped instrument with strings that produce musical sounds when wind blows on them",
      pos: :noun
    },
    %{
      word: "afflatus",
      definition: "creative inspiration, especially as if from a divine source",
      pos: :noun
    },
    %{word: "aleatory", definition: "unplanned; random; depending on chance", pos: :adjective},
    %{
      word: "alpenglow",
      definition: "a reddish glow often seen on mountain summits before sunrise or after sunset",
      pos: :noun
    },
    %{word: "ambit", definition: "purview; the range, scope, or extent of something", pos: :noun},
    %{word: "anatine", definition: "resembling or relating to a duck", pos: :adjective},
    %{
      word: "antedate",
      definition: "to date a check earlier than the actual date; to precede in time",
      pos: :verb
    },
    %{
      word: "antiphon",
      definition: "a verse or response sung after a Psalm; a chant sung alternately",
      pos: :noun
    },
    %{
      word: "Apollonian",
      definition: "calm and reasonable; cool-headed; relating to order and harmony",
      pos: :adjective
    },
    %{
      word: "apperceptive",
      definition: "understanding new things by comparing to past experiences",
      pos: :adjective
    },
    %{
      word: "arcadia",
      definition: "a region or setting of rural pleasure and peacefulness; an idyllic place",
      pos: :noun
    },
    %{
      word: "arrogate",
      definition: "to claim unwarrantably or presumptuously; to assume without right",
      pos: :verb
    },
    %{
      word: "astringent",
      definition: "stern or severe; austere; causing the contraction of body tissues",
      pos: :adjective
    },
    %{
      word: "Augean stable",
      definition: "something filled with filth, corruption, or neglect on a vast scale",
      pos: :noun
    },
    %{
      word: "autochthonous",
      definition: "aboriginal; indigenous; native to a particular region",
      pos: :adjective
    },
    %{
      word: "badinage",
      definition: "playful, teasing conversation filled with witty banter",
      pos: :noun
    },
    %{
      word: "bailiwick",
      definition: "a person's area of skill, knowledge, authority, or work",
      pos: :noun
    },
    %{
      word: "balustrade",
      definition: "a staircase railing; a row of balusters topped by a rail",
      pos: :noun
    },
    %{word: "benison", definition: "a spoken blessing", pos: :noun},
    %{
      word: "bete noire",
      definition: "a person or thing especially disliked or dreaded; a bane or bugbear",
      pos: :noun
    },
    %{
      word: "biota",
      definition:
        "the animal and plant life of a particular region, habitat, or geological period",
      pos: :noun
    },
    %{
      word: "bivouac",
      definition: "to make a temporary encampment under little or no shelter",
      pos: :verb
    },
    %{
      word: "blandishment",
      definition:
        "something that tends to flatter, coax, or entice; a flattering action or speech",
      pos: :noun
    },
    %{word: "boscage", definition: "a thicket of trees or shrubs; dense woodland", pos: :noun},
    %{
      word: "bowdlerize",
      definition: "to remove from a text material considered inappropriate or offensive",
      pos: :verb
    },
    %{
      word: "bravura",
      definition: "great technical skill and brilliance shown in a performance or activity",
      pos: :noun
    },
    %{word: "brumal", definition: "of or relating to winter; wintry", pos: :adjective},
    %{
      word: "bumptious",
      definition: "offensively self-assertive; presumptuously conceited",
      pos: :adjective
    },
    %{
      word: "bwana",
      definition: "in East Africa, a boss or master; often used as a title or form of address",
      pos: :noun
    },
    %{
      word: "caesura",
      definition: "any break, pause, or interruption; a pause near the middle of a line of verse",
      pos: :noun
    },
    %{
      word: "canard",
      definition: "a rumor; an unfounded, false, or fabricated report",
      pos: :noun
    },
    %{
      word: "captious",
      definition: "fond of pointing out minor mistakes or raising trivial objections",
      pos: :adjective
    },
    %{
      word: "Cassandra",
      definition: "a person who predicts misfortune or disaster, especially when disbelieved",
      pos: :noun
    },
    %{
      word: "catechize",
      definition: "to teach by asking questions and receiving answers; to instruct orally",
      pos: :verb
    },
    %{word: "cerulean", definition: "deep blue; sky blue; azure", pos: :adjective},
    %{
      word: "chaparral",
      definition: "dense vegetation of shrubby plants and small trees, typical of dry climates",
      pos: :noun
    },
    %{
      word: "clerisy",
      definition: "a distinct class of educated or intellectual people",
      pos: :noun
    },
    %{word: "clishmaclaver", definition: "gossip; idle or foolish talk", pos: :noun},
    %{word: "clowder", definition: "a group or cluster of cats", pos: :noun},
    %{
      word: "cockalorum",
      definition: "a boastful or self-important person; a crowing little cock",
      pos: :noun
    },
    %{
      word: "conjunctiva",
      definition:
        "the mucous membrane that covers the front of the eye and lines the inside of the eyelids",
      pos: :noun
    },
    %{
      word: "coppice",
      definition:
        "a small area of woodland where trees are periodically cut back to promote new growth",
      pos: :noun
    },
    %{
      word: "costive",
      definition: "slow in action or expressing ideas; constipated",
      pos: :adjective
    },
    %{
      word: "couchant",
      definition: "crouching; lying down with the head up, especially in heraldry",
      pos: :adjective
    },
    %{
      word: "contrapposto",
      definition:
        "an artistic pose in which the weight is on one foot, creating a twist in the body",
      pos: :noun
    },
    %{
      word: "contretemps",
      definition: "an inopportune or embarrassing occurrence or situation; a dispute or argument",
      pos: :noun
    },
    %{
      word: "corniche",
      definition: "a road running alongside a coast, usually built on an embankment or cliff",
      pos: :noun
    },
    %{word: "Croesus", definition: "a very rich person; one of immense wealth", pos: :noun},
    %{
      word: "curio",
      definition: "a rare, unusual, or intriguing object; a collector's curiosity",
      pos: :noun
    },
    %{
      word: "cyclopean",
      definition: "huge or massive; relating to the Cyclops; denoting ancient massive stonework",
      pos: :adjective
    },
    %{
      word: "cynosure",
      definition: "the center of attention or attraction; a point to which all eyes are directed",
      pos: :noun
    },
    %{
      word: "debonair",
      definition: "having a sophisticated charm; carefree; courteous and charming",
      pos: :adjective
    },
    %{word: "dekko", definition: "a quick look; a glance", pos: :noun},
    %{
      word: "deliquesce",
      definition: "to melt or become soft or liquid gradually through absorption of moisture",
      pos: :verb
    },
    %{
      word: "delphic",
      definition:
        "unclear; ambiguous; confusing; like the pronouncements of the oracle at Delphi",
      pos: :adjective
    },
    %{
      word: "demotic",
      definition: "of or pertaining to the ordinary, everyday form of a language; vernacular",
      pos: :adjective
    },
    %{
      word: "desiderium",
      definition: "a longing or yearning, especially for something lost or absent",
      pos: :noun
    },
    %{word: "dextral", definition: "of or on the right side; right-handed", pos: :adjective},
    %{
      word: "dilatory",
      definition: "late or tardy; causing or tending to cause delay",
      pos: :adjective
    },
    %{
      word: "divertissement",
      definition: "a minor entertainment or diversion; a short, light performance",
      pos: :noun
    },
    %{
      word: "doughty",
      definition: "brave, strong, and determined; steadfastly courageous",
      pos: :adjective
    },
    %{
      word: "dragon's teeth",
      definition: "seeds of future conflict; something that will cause trouble later",
      pos: :noun
    },
    %{
      word: "dudgeon",
      definition: "a feeling of offense or deep resentment; indignant anger",
      pos: :noun
    },
    %{
      word: "emollient",
      definition: "having the power of softening or relaxing; soothing, especially to the skin",
      pos: :adjective
    },
    %{
      word: "enceinte",
      definition: "pregnant; within the enclosing walls of a fortified place",
      pos: :adjective
    },
    %{
      word: "ensconce",
      definition: "to settle securely or snugly; to cover or shelter; to hide securely",
      pos: :verb
    },
    %{
      word: "epistolary",
      definition: "of, relating to, or suitable to a letter; consisting of or written as letters",
      pos: :adjective
    },
    %{
      word: "equanimous",
      definition: "mentally calm and composed; even-tempered",
      pos: :adjective
    },
    %{
      word: "ergophobia",
      definition: "an aversion to work; an irrational fear or reluctance to work",
      pos: :noun
    },
    %{word: "esurient", definition: "hungry, greedy, or eager for something", pos: :adjective},
    %{
      word: "etui",
      definition: "a small, decorative bag or case for carrying tiny items",
      pos: :noun
    },
    %{
      word: "eutrophication",
      definition:
        "the process by which a body of water becomes enriched in dissolved nutrients, promoting plant growth",
      pos: :noun
    },
    %{word: "evince", definition: "to clearly show or demonstrate; to make evident", pos: :verb},
    %{
      word: "exiguous",
      definition: "scant; meager; small; slender; insufficient in quantity",
      pos: :adjective
    },
    %{
      word: "faineant",
      definition: "lazy or idle; an ineffective person who does nothing",
      pos: :adjective
    },
    %{
      word: "farrago",
      definition: "a confused mixture; a hodgepodge or medley of unrelated things",
      pos: :noun
    },
    %{
      word: "fissiparous",
      definition: "tending to break up into parts; creating disunity or dissension",
      pos: :adjective
    },
    %{
      word: "fig leaf",
      definition: "something intended to conceal what may be considered indecorous or indecent",
      pos: :noun
    },
    %{word: "frangible", definition: "brittle or easily broken; fragile", pos: :adjective},
    %{
      word: "frowsy",
      definition: "having a messy, untidy, or dirty appearance; slovenly",
      pos: :adjective
    },
    %{
      word: "fulgurate",
      definition: "to flash or dart with sudden brilliance, as lightning",
      pos: :verb
    },
    %{word: "fuliginous", definition: "sooty or dark; resembling smoke or soot", pos: :adjective},
    %{
      word: "funicular",
      definition:
        "a cable railway, especially one on a mountainside, where ascending and descending cars are counterbalanced",
      pos: :noun
    },
    %{
      word: "gainsay",
      definition: "to deny, dispute, or contradict; to speak against",
      pos: :verb
    },
    %{
      word: "gauche",
      definition: "socially awkward; tactless; lacking grace or social polish",
      pos: :adjective
    },
    %{
      word: "gibbous",
      definition: "describing the moon when it is more than half illuminated but not yet full",
      pos: :adjective
    },
    %{
      word: "glabrous",
      definition: "bald; hairless; smooth; without hair or down",
      pos: :adjective
    },
    %{
      word: "gloaming",
      definition: "twilight; the moments right after the sun sets; dusk",
      pos: :noun
    },
    %{
      word: "griot",
      definition:
        "a West African storyteller or musician who preserves and tells tribal histories and genealogies",
      pos: :noun
    },
    %{
      word: "hidebound",
      definition:
        "unwilling or unable to change because of tradition or convention; narrow-minded",
      pos: :adjective
    },
    %{
      word: "hypethral",
      definition: "of a classical building, wholly or partly open to the sky; without a roof",
      pos: :adjective
    },
    %{
      word: "kairos",
      definition:
        "an opportune moment for significant action or change; the right or critical time",
      pos: :noun
    },
    %{
      word: "indolent",
      definition: "slothful; avoiding exertion; habitually lazy",
      pos: :adjective
    },
    %{
      word: "integument",
      definition: "a tough outer protective layer, especially of an animal or plant",
      pos: :noun
    },
    %{
      word: "intersubjective",
      definition: "existing between conscious minds; shared by more than one conscious mind",
      pos: :adjective
    },
    %{
      word: "involute",
      definition: "complex or intricate in design; rolled inward at the edges",
      pos: :adjective
    },
    %{
      word: "irenic",
      definition: "conciliatory or peace-making; favoring peace or reconciliation",
      pos: :adjective
    },
    %{
      word: "irredentist",
      definition:
        "one who advocates the annexation of regions belonging to another country based on ethnic or historical ties",
      pos: :noun
    },
    %{
      word: "jeremiad",
      definition: "a prolonged lamentation or complaint; a list of woes",
      pos: :noun
    },
    %{
      word: "jouska",
      definition:
        "the mental habit of rehearsing or imagining conversations that never actually occurred",
      pos: :noun
    },
    %{
      word: "lagniappe",
      definition: "a small gift or bonus, often given by a merchant to a customer",
      pos: :noun
    },
    %{
      word: "latitudinarian",
      definition: "a person who is open-minded and tolerant, especially in religious matters",
      pos: :noun
    },
    %{
      word: "lothario",
      definition: "a man who obsessively seduces and deceives women; a rake",
      pos: :noun
    },
    %{
      word: "lucubration",
      definition: "hard and difficult study, especially by lamplight; the product of such study",
      pos: :noun
    },
    %{
      word: "ludic",
      definition: "playful in an aimless way; relating to spontaneous play",
      pos: :adjective
    },
    %{
      word: "luxuriant",
      definition: "rich and profuse in growth; lush; producing abundantly",
      pos: :adjective
    },
    %{word: "mantic", definition: "of or relating to divination or prophecy", pos: :adjective},
    %{
      word: "marmoreal",
      definition: "resembling marble; white, smooth, and cold like marble",
      pos: :adjective
    },
    %{
      word: "meatus",
      definition: "an opening or channel, especially in a bony structure such as the ear or nose",
      pos: :noun
    },
    %{
      word: "mephitic",
      definition: "offensive to the smell; noxious; poisonous; foul-smelling",
      pos: :adjective
    },
    %{
      word: "metanoia",
      definition:
        "a profound transformation in one's outlook, often associated with spiritual awakening",
      pos: :noun
    },
    %{
      word: "metonymy",
      definition:
        "the use of a related word to refer to the thing itself, e.g., 'crown' meaning king",
      pos: :noun
    },
    %{word: "minatory", definition: "serving to warn or threaten; menacing", pos: :adjective},
    %{
      word: "mizzle",
      definition: "to lightly rain or drizzle; a combination of mist and drizzle",
      pos: :verb
    },
    %{
      word: "modish",
      definition: "in the current fashion; stylish; fashionably modern",
      pos: :adjective
    },
    %{
      word: "modus vivendi",
      definition:
        "an arrangement that allows conflicting parties to coexist; a compromise acceptable to all",
      pos: :noun
    },
    %{
      word: "mondegreen",
      definition:
        "a word or phrase resulting from a mishearing of another, especially in a song or poem",
      pos: :noun
    },
    %{word: "moschate", definition: "having a musky smell or scent", pos: :adjective},
    %{
      word: "mussitate",
      definition: "to mutter or mumble; to move the lips without making a sound",
      pos: :verb
    },
    %{
      word: "myrmidon",
      definition: "a loyal follower who executes orders without question; a henchman",
      pos: :noun
    },
    %{word: "nephritic", definition: "of or relating to the kidneys", pos: :adjective},
    %{
      word: "nimiety",
      definition: "excess; a quantity much larger than is needed; superfluity",
      pos: :noun
    },
    %{
      word: "noetic",
      definition: "relating to mental activity or the intellect; of or relating to the mind",
      pos: :adjective
    },
    %{word: "nosegay", definition: "a small bunch or bouquet of flowers; a posy", pos: :noun},
    %{
      word: "nugatory",
      definition: "worthless; futile; of no importance or value",
      pos: :adjective
    },
    %{
      word: "officious",
      definition:
        "offering one's services when they are neither wanted nor needed; intrusively helpful",
      pos: :adjective
    },
    %{
      word: "opprobrium",
      definition: "public humiliation, harsh criticism, or disgrace; censure",
      pos: :noun
    },
    %{
      word: "orotund",
      definition: "having a rich and powerful sound; pompous or full in style",
      pos: :adjective
    },
    %{
      word: "orthopraxic",
      definition:
        "relating to the correction of physical deformities; correct practice or action",
      pos: :adjective
    },
    %{
      word: "pachyderm",
      definition: "a thick-skinned mammal, especially an elephant, hippopotamus, or rhinoceros",
      pos: :noun
    },
    %{
      word: "palaver",
      definition: "unnecessary elaborate or complex procedure; idle talk or chatter",
      pos: :noun
    },
    %{
      word: "panegyric",
      definition:
        "a lofty oration or piece of writing in praise of someone or something; a eulogy",
      pos: :noun
    },
    %{
      word: "Panglossian",
      definition:
        "characterized by extreme optimism, especially in the face of unrelieved hardship",
      pos: :adjective
    },
    %{
      word: "panjandrum",
      definition: "a self-important or pretentious official; a pompous person of influence",
      pos: :noun
    },
    %{
      word: "parlous",
      definition: "perilous; dangerous; full of uncertainty or difficulty",
      pos: :adjective
    },
    %{
      word: "peal",
      definition: "a loud, repeated, or reverberating sound of thunder, laughter, or bells",
      pos: :noun
    },
    %{
      word: "percipience",
      definition:
        "the ability to understand or notice something easily; keen insight or perception",
      pos: :noun
    },
    %{
      word: "perfervid",
      definition: "very fervent; extremely ardent; intensely impassioned",
      pos: :adjective
    },
    %{
      word: "picayune",
      definition: "small; trifling; petty; of little value or importance",
      pos: :adjective
    },
    %{
      word: "pillory",
      definition:
        "a means for exposing someone to public scorn or ridicule; a wooden frame for punishment",
      pos: :noun
    },
    %{
      word: "piquant",
      definition:
        "having a pleasantly sharp flavor or stimulating quality; intellectually interesting",
      pos: :adjective
    },
    %{
      word: "plangent",
      definition: "resoundingly loud, especially with a plaintive quality, as of a bell",
      pos: :adjective
    },
    %{
      word: "pneuma",
      definition:
        "the vital spirit, soul, or creative force of a person; breath or spirit in ancient philosophy",
      pos: :noun
    },
    %{
      word: "ponderous",
      definition: "heavy, awkward, or unwieldy; dull and labored in style",
      pos: :adjective
    },
    %{
      word: "portage",
      definition: "the carrying of boats or goods overland from one body of water to another",
      pos: :noun
    },
    %{
      word: "prescind",
      definition: "to cut off or detach mentally; to take one's mind away from something",
      pos: :verb
    },
    %{
      word: "prochronism",
      definition:
        "a chronological error in which a person or event is assigned an earlier date than the actual one",
      pos: :noun
    },
    %{
      word: "procrustean",
      definition:
        "ruthlessly disregarding individual differences; enforcing uniformity without regard to circumstances",
      pos: :adjective
    },
    %{
      word: "prolepsis",
      definition:
        "the anticipation of future objections or events in literature or speech; a flash-forward",
      pos: :noun
    },
    %{word: "pulchritude", definition: "physical beauty, especially of a person", pos: :noun},
    %{
      word: "quiddity",
      definition:
        "the essential nature or quality that defines something and sets it apart from others",
      pos: :noun
    },
    %{
      word: "ravel",
      definition: "to confuse or complicate a question or situation; to untangle or unravel",
      pos: :verb
    },
    %{
      word: "recondite",
      definition:
        "hidden from view; difficult for one of ordinary knowledge to comprehend; abstruse",
      pos: :adjective
    },
    %{
      word: "recrudescence",
      definition:
        "the resurgence of an undesirable condition or activity that had previously subsided",
      pos: :noun
    },
    %{
      word: "redoubtable",
      definition: "causing fear or alarm; formidable; commanding respect or awe",
      pos: :adjective
    },
    %{
      word: "refulgence",
      definition: "a radiant or resplendent quality; brilliance; dazzling brightness",
      pos: :noun
    },
    %{
      word: "regnant",
      definition: "exercising rule; reigning; having the chief power; dominant",
      pos: :adjective
    },
    %{
      word: "repine",
      definition: "to feel or express discontent; to fret or complain",
      pos: :verb
    },
    %{
      word: "repugn",
      definition: "to contend against; to oppose; to be repugnant to",
      pos: :verb
    },
    %{
      word: "revanche",
      definition:
        "the policy of a state intent on regaining territory lost to other states as a result of war",
      pos: :noun
    },
    %{word: "roturier", definition: "a commoner; a person of non-noble birth", pos: :noun},
    %{
      word: "ruction",
      definition: "a disorderly commotion or conflict; a noisy quarrel or fight",
      pos: :noun
    },
    %{
      word: "sacristy",
      definition: "a room in a church where sacred vestments and vessels are stored",
      pos: :noun
    },
    %{
      word: "sagittate",
      definition: "shaped like an arrowhead; triangular with the base lobes pointing backward",
      pos: :adjective
    },
    %{
      word: "salubrious",
      definition: "conducive to health or well-being; healthful; wholesome",
      pos: :adjective
    },
    %{
      word: "sangfroid",
      definition:
        "composure or coolness, sometimes excessive, shown in danger or trying circumstances",
      pos: :noun
    },
    %{
      word: "sartorial",
      definition: "of or relating to a tailor, tailored clothes, or style of dress",
      pos: :adjective
    },
    %{
      word: "saturnalian",
      definition: "of or relating to unrestrained, licentious revelry; riotously merry",
      pos: :adjective
    },
    %{
      word: "saturnine",
      definition:
        "gloomy; having a heavy or forbidding aspect; sardonic and sluggish in temperament",
      pos: :adjective
    },
    %{
      word: "scapegrace",
      definition:
        "a reckless or mischievous person, often with a charm that redeems their faults",
      pos: :noun
    },
    %{
      word: "sclerotic",
      definition:
        "becoming rigid and unresponsive; losing the ability to adapt to new conditions",
      pos: :adjective
    },
    %{
      word: "scofflaw",
      definition: "a person who flouts the law or accepted conventions",
      pos: :noun
    },
    %{
      word: "seigniorage",
      definition:
        "profit made by a government by issuing currency, especially the difference between face value and production cost",
      pos: :noun
    },
    %{
      word: "sempiternal",
      definition: "everlasting; eternal; without beginning or end",
      pos: :adjective
    },
    %{
      word: "senescence",
      definition: "the state of being old; the process of becoming old; biological aging",
      pos: :noun
    },
    %{
      word: "sententious",
      definition: "expressing moral judgments in a self-righteous manner; fond of moralizing",
      pos: :adjective
    },
    %{
      word: "shambolic",
      definition: "very disorganized, messy, or confused; in a state of chaos",
      pos: :adjective
    },
    %{
      word: "sibyl",
      definition: "a female prophet or fortune-teller; a prophetess in ancient times",
      pos: :noun
    },
    %{
      word: "simpatico",
      definition:
        "agreeable and likeable; being on the same wavelength; congenial and sympathetic",
      pos: :adjective
    },
    %{
      word: "sine qua non",
      definition: "an essential condition; something absolutely indispensable or necessary",
      pos: :noun
    },
    %{word: "sinistral", definition: "of or on the left side; left-handed", pos: :adjective},
    %{word: "skosh", definition: "a small amount; a bit or jot", pos: :noun},
    %{
      word: "snood",
      definition:
        "an ornamental hairnet or fabric bag worn over the hair at the back of a woman's head",
      pos: :noun
    },
    %{
      word: "sop",
      definition:
        "something given to pacify or quiet someone, or offered as a bribe or concession",
      pos: :noun
    },
    %{
      word: "spelean",
      definition: "of, pertaining to, or inhabiting a cave or caves",
      pos: :adjective
    },
    %{
      word: "spindrift",
      definition: "mist or light foam blown from wave crests by the wind",
      pos: :noun
    },
    %{
      word: "splenetic",
      definition: "irritable or prone to bouts of anger; bad-tempered and spiteful",
      pos: :adjective
    },
    %{
      word: "spoliation",
      definition:
        "the deliberate destruction of something, especially documents, often to avoid legal consequences",
      pos: :noun
    },
    %{
      word: "sprezzatura",
      definition: "casual charisma; making something difficult look effortlessly easy",
      pos: :noun
    },
    %{
      word: "squib",
      definition: "a short piece of satirical or witty writing; a small firecracker",
      pos: :noun
    },
    %{
      word: "stertorous",
      definition: "loud, harsh, labored breathing or gasps; snoring",
      pos: :adjective
    },
    %{
      word: "stolid",
      definition: "unemotional; impassive; not easily moved or excited",
      pos: :adjective
    },
    %{
      word: "subaltern",
      definition: "lower in rank; subordinate; a junior officer or one of inferior rank",
      pos: :noun
    },
    %{
      word: "supervene",
      definition: "to follow closely; to occur as an unexpected or extraneous development",
      pos: :verb
    },
    %{
      word: "supine",
      definition:
        "inactive, passive, or inert, especially from indolence or indifference; lying face upward",
      pos: :adjective
    },
    %{
      word: "sybaritic",
      definition: "loving luxury or pleasure; characteristic of one devoted to sensual enjoyment",
      pos: :adjective
    },
    %{
      word: "teleology",
      definition:
        "the philosophical study of purpose or design in nature; the belief that all things have an ultimate purpose",
      pos: :noun
    },
    %{
      word: "temerity",
      definition: "reckless boldness or rashness; excessive confidence",
      pos: :noun
    },
    %{
      word: "temporize",
      definition:
        "to avoid making a decision or giving a definite answer in order to gain more time",
      pos: :verb
    },
    %{
      word: "tergiversate",
      definition: "to repeatedly change one's attitude or opinions; to equivocate",
      pos: :verb
    },
    %{
      word: "truculent",
      definition: "eager or quick to argue or fight; aggressively defiant",
      pos: :adjective
    },
    %{
      word: "tsuris",
      definition: "trouble, distress, or emotional turmoil; aggravation",
      pos: :noun
    },
    %{
      word: "unvarnished",
      definition: "plain; clear; straightforward; without embellishment or concealment",
      pos: :adjective
    },
    %{
      word: "urbane",
      definition: "suave and polished in manner; refined and sophisticated, as if from city life",
      pos: :adjective
    },
    %{
      word: "verve",
      definition: "enthusiasm and vigor, as in literary or artistic work; vivacity and spirit",
      pos: :noun
    },
    %{
      word: "vitrine",
      definition: "a glass display case, especially for art objects or collectibles",
      pos: :noun
    },
    %{word: "welkin", definition: "the sky or heaven; the upper atmosphere", pos: :noun},
    %{
      word: "weltschmerz",
      definition: "sadness from comparing the world as it is to an ideal; sentimental pessimism",
      pos: :noun
    },
    %{
      word: "xeric",
      definition: "of or relating to a very dry habitat or environment",
      pos: :adjective
    },
    %{
      word: "xylography",
      definition: "the art of engraving on wood, or of printing from such engravings",
      pos: :noun
    },
    %{
      word: "adret",
      definition: "the slope of a mountain that faces the sun and receives more direct sunlight",
      pos: :noun
    },
    %{
      word: "aestival",
      definition: "relating to summer; occurring in or characteristic of summer",
      pos: :adjective
    },
    %{
      word: "alexithymia",
      definition: "inability to identify or describe one's own emotions or feelings",
      pos: :noun
    },
    %{
      word: "agonistic",
      definition: "combative or polemical; relating to conflict or competition",
      pos: :adjective
    },
    %{
      word: "amanuensis",
      definition: "a literary or artistic assistant who takes dictation or copies manuscripts",
      pos: :noun
    },
    %{
      word: "anecdoche",
      definition: "a disjointed conversation in which everyone talks at once but no one listens",
      pos: :noun
    },
    %{
      word: "aphorism",
      definition: "a concise, pithy, and memorable expression of general truth; a maxim",
      pos: :noun
    },
    %{
      word: "apotheosis",
      definition:
        "the elevation of a person to divine status; the ideal or perfect example of something",
      pos: :noun
    },
    %{
      word: "avouch",
      definition: "to openly and honestly admit or affirm something; to vouch for",
      pos: :verb
    },
    %{word: "billet-doux", definition: "a love letter; a tender romantic note", pos: :noun},
    %{
      word: "bluff",
      definition: "heartily outspoken and good-natured; directly frank without subtlety",
      pos: :adjective
    },
    %{
      word: "breviloquent",
      definition: "speaking or expressed in a concise or terse style; using brevity of speech",
      pos: :adjective
    },
    %{
      word: "cavernous",
      definition: "like a cavern; huge and hollow; deep-set and hollow-sounding",
      pos: :adjective
    },
    %{
      word: "chary",
      definition: "cautious, hesitant, or wary about taking risks; careful",
      pos: :adjective
    },
    %{
      word: "commorient",
      definition: "dying at the same time as another person; said of those who die together",
      pos: :adjective
    },
    %{
      word: "condign",
      definition: "fitting as a punishment; well-deserved and appropriate",
      pos: :adjective
    },
    %{
      word: "debouch",
      definition: "to move from a narrow or confined space into a wide open area",
      pos: :verb
    },
    %{
      word: "descant",
      definition:
        "a counterpoint or melody sung above a simple musical theme; a comment or variation on a subject",
      pos: :noun
    },
    %{
      word: "diptych",
      definition:
        "any work comprising two opposing or complementary parts; a two-paneled artwork",
      pos: :noun
    },
    %{
      word: "distal",
      definition: "remote from the point of attachment or origin; situated away from the center",
      pos: :adjective
    },
    %{
      word: "ellipsism",
      definition:
        "a deep sadness from realizing you will never know the full story of history or the future",
      pos: :noun
    },
    %{
      word: "eudemonic",
      definition: "pertaining or conducive to happiness; producing well-being",
      pos: :adjective
    },
    %{
      word: "exacta",
      definition:
        "a bet in which the first two finishers in a race must be predicted in correct order",
      pos: :noun
    },
    %{
      word: "expatiate",
      definition: "to talk or write at length and in detail; to elaborate or expand upon",
      pos: :verb
    },
    %{
      word: "hardscrabble",
      definition: "demanding much effort for little reward; harsh and unrewarding",
      pos: :adjective
    },
    %{
      word: "heath",
      definition: "an area of open uncultivated land overgrown with shrubs; an evergreen shrub",
      pos: :noun
    },
    %{
      word: "inconnu",
      definition: "a person or thing that is unfamiliar or unknown; a stranger",
      pos: :noun
    },
    %{word: "intromit", definition: "to insert, introduce, or admit; to allow entry", pos: :verb},
    %{
      word: "irrefrangible",
      definition: "impossible to break or violate; inviolable; not to be ignored",
      pos: :adjective
    },
    %{
      word: "klatch",
      definition: "a social gathering, especially one for conversation and coffee",
      pos: :noun
    },
    %{
      word: "liberosis",
      definition: "the desire to let go of worries and stop caring so much about every detail",
      pos: :noun
    },
    %{
      word: "lycanthropy",
      definition:
        "a delusion in which a person believes they have transformed into a wolf or other wild animal",
      pos: :noun
    },
    %{
      word: "meliorism",
      definition:
        "the doctrine that the world tends to improve or can be made better through human effort",
      pos: :noun
    },
    %{
      word: "mesial",
      definition: "toward the middle of the jaw; directed toward the midline of the dental arch",
      pos: :adjective
    },
    %{
      word: "nabob",
      definition: "a very rich or important person; someone of great wealth and influence",
      pos: :noun
    },
    %{
      word: "phatic",
      definition:
        "describing speech used to build social bonds rather than to convey information, such as pleasantries",
      pos: :adjective
    },
    %{
      word: "querulous",
      definition: "complaining in a petulant or whining manner; given to expressing grievances",
      pos: :adjective
    },
    %{
      word: "resile",
      definition: "to retreat from a position or commitment; to spring back or rebound",
      pos: :verb
    },
    %{
      word: "riant",
      definition: "laughing or smiling brightly; cheerful and pleasant",
      pos: :adjective
    },
    %{
      word: "riparian",
      definition: "of, relating to, or situated on the bank of a river or other body of water",
      pos: :adjective
    },
    %{
      word: "sough",
      definition: "to make a moaning, whistling, or rushing sound, as wind through trees",
      pos: :verb
    },
    %{
      word: "unctuous",
      definition: "excessively flattering or ingratiating; oily in texture; smooth and greasy",
      pos: :adjective
    },
    %{
      word: "unshod",
      definition: "barefoot; not wearing shoes; without horseshoes",
      pos: :adjective
    },
    %{
      word: "vilipend",
      definition: "to vilify or depreciate; to regard or treat as worthless",
      pos: :verb
    },
    %{
      word: "weir",
      definition: "a small dam in a river or stream to raise the water level or divert the flow",
      pos: :noun
    },
    %{
      word: "anfractuous",
      definition: "winding or circuitous; full of twists and turns; sinuous",
      pos: :adjective
    },
    %{
      word: "apophenia",
      definition:
        "the tendency to perceive meaningful connections or patterns between unrelated things",
      pos: :noun
    },
    %{
      word: "cathexis",
      definition:
        "the concentration of mental or emotional energy on a particular person, idea, or object",
      pos: :noun
    },
    %{
      word: "noctilucent",
      definition:
        "luminous at night; applied especially to high-altitude clouds visible in deep twilight",
      pos: :adjective
    },
    %{
      word: "tmesis",
      definition:
        "the insertion of one or more words into a compound word or phrase, e.g., 'abso-blooming-lutely'",
      pos: :noun
    },
    %{
      word: "velleity",
      definition:
        "a wish or inclination not strong enough to lead to action; the very lowest degree of volition",
      pos: :noun
    },
    %{
      word: "anodyne",
      definition:
        "not likely to provoke controversy or strong emotion; innocuous; a painkilling substance",
      pos: :adjective
    },
    %{
      word: "chthonic",
      definition: "concerning, belonging to, or inhabiting the underworld",
      pos: :adjective
    },
    %{
      word: "fugacious",
      definition: "tending to disappear quickly; fleeting; evanescent",
      pos: :adjective
    },
    %{word: "lacustrine", definition: "relating to or associated with lakes", pos: :adjective},
    %{
      word: "lapidary",
      definition:
        "relating to the cutting, polishing, or engraving of gems; of language, elegant and concise",
      pos: :adjective
    },
    %{
      word: "nacreous",
      definition: "resembling mother-of-pearl; lustrous, iridescent, and pearly",
      pos: :adjective
    },
    %{
      word: "numinous",
      definition:
        "having a strong religious or spiritual quality; suggesting the presence of a divinity",
      pos: :adjective
    },
    %{
      word: "palimpsest",
      definition:
        "a manuscript with earlier writing erased and overwritten; anything bearing traces of an earlier form",
      pos: :noun
    },
    %{
      word: "petrichor",
      definition: "the pleasant, earthy smell produced when rain falls on dry soil",
      pos: :noun
    },
    %{word: "susurrus", definition: "a whispering or rustling sound; a soft murmur", pos: :noun},
    %{
      word: "crepuscular",
      definition: "of or relating to twilight; appearing or active at dusk or dawn",
      pos: :adjective
    },
    %{
      word: "diaphanous",
      definition: "light, delicate, and translucent, especially of fabric; sheer",
      pos: :adjective
    },
    %{word: "gelid", definition: "icy cold; extremely cold; frigid", pos: :adjective},
    %{
      word: "horripilation",
      definition:
        "the erection of hairs on the skin due to cold, fear, or excitement; goosebumps",
      pos: :noun
    },
    %{
      word: "inspissate",
      definition: "to thicken or condense, as by evaporation; to make or become thicker",
      pos: :verb
    },
    %{
      word: "liminal",
      definition:
        "relating to a transitional stage; occupying a position at the boundary between two states",
      pos: :adjective
    },
    %{
      word: "pavonine",
      definition:
        "resembling a peacock; iridescent like a peacock's feathers; of or relating to peacocks",
      pos: :adjective
    },
    %{
      word: "rubicund",
      definition: "having a ruddy or florid complexion; naturally red-faced",
      pos: :adjective
    },
    %{
      word: "solecism",
      definition:
        "a grammatical mistake in speech or writing; a breach of good manners or social etiquette",
      pos: :noun
    },
    %{
      word: "tenebrous",
      definition: "dark, shadowy, and gloomy; obscure and mysterious",
      pos: :adjective
    },
    %{word: "cachinnate", definition: "to laugh loudly or immoderately; to cackle", pos: :verb},
    %{
      word: "caliginous",
      definition: "dark, misty, and obscure; dim and gloomy",
      pos: :adjective
    },
    %{
      word: "diurnal",
      definition: "of or during the daytime; occurring every day; daily",
      pos: :adjective
    },
    %{
      word: "effluvium",
      definition: "an unpleasant or noxious odor or vapor; a harmful or invisible emanation",
      pos: :noun
    },
    %{
      word: "eldritch",
      definition: "strange and sinister; weird and ghostly; uncanny and frightening",
      pos: :adjective
    },
    %{
      word: "lambent",
      definition:
        "of light or fire, gleaming or flickering lightly over a surface; gently brilliant",
      pos: :adjective
    },
    %{
      word: "otiose",
      definition: "serving no useful purpose; futile; of a person, lazy or idle",
      pos: :adjective
    },
    %{
      word: "penumbra",
      definition:
        "the partially shaded outer region of a shadow; any peripheral or indeterminate area",
      pos: :noun
    },
    %{
      word: "ululation",
      definition: "a prolonged, wavering, high-pitched howl or wail",
      pos: :noun
    },
    %{
      word: "usufruct",
      definition:
        "the right to enjoy the use and benefits of another's property without destroying or diminishing it",
      pos: :noun
    },
    %{
      word: "abnegate",
      definition:
        "to renounce or deny oneself something; to give up or surrender a right or claim",
      pos: :verb
    },
    %{
      word: "defenestration",
      definition: "the act of throwing someone or something out of a window",
      pos: :noun
    },
    %{
      word: "hiraeth",
      definition:
        "a Welsh concept of deep longing or homesickness, tinged with grief for something lost or never was",
      pos: :noun
    },
    %{
      word: "lassitude",
      definition: "physical or mental weariness; lack of energy; lethargy",
      pos: :noun
    },
    %{
      word: "lugubrious",
      definition: "looking or sounding sad and dismal; excessively mournful",
      pos: :adjective
    },
    %{
      word: "meretricious",
      definition:
        "apparently attractive but having in reality little value; falsely alluring; showy or insincere",
      pos: :adjective
    },
    %{
      word: "perspicacious",
      definition: "having a ready insight into things; shrewd; acutely perceptive",
      pos: :adjective
    },
    %{
      word: "sillage",
      definition: "the scent trail left in the air by someone wearing perfume",
      pos: :noun
    },
    %{
      word: "turpitude",
      definition: "wickedness or depravity; corrupt or vicious behavior",
      pos: :noun
    },
    %{
      word: "vituperate",
      definition: "to censure or berate harshly; to abuse or revile with sharp, bitter language",
      pos: :verb
    },
    %{
      word: "anhedonia",
      definition: "the inability to feel pleasure in activities that are normally enjoyable",
      pos: :noun
    },
    %{
      word: "contumacious",
      definition: "stubbornly disobedient to authority; rebelliously insubordinate",
      pos: :adjective
    },
    %{
      word: "limpid",
      definition:
        "of liquid, perfectly clear and transparent; of writing or music, clear and easily understood",
      pos: :adjective
    },
    %{
      word: "loquacious",
      definition: "tending to talk a great deal; talkative; garrulous",
      pos: :adjective
    },
    %{
      word: "mellifluous",
      definition: "of sound, pleasantly smooth and musical; sweet-sounding; flowing like honey",
      pos: :adjective
    },
    %{
      word: "obstreperous",
      definition: "noisy and difficult to control; clamorous; boisterous",
      pos: :adjective
    },
    %{
      word: "opalescent",
      definition:
        "showing varying colors as if with an inner glow; having a milky iridescence like an opal",
      pos: :adjective
    },
    %{
      word: "plenipotentiary",
      definition:
        "a person, especially a diplomat, invested with full powers to act on behalf of their government",
      pos: :noun
    },
    %{
      word: "sanguine",
      definition:
        "optimistic or positive, especially in a difficult situation; blood-red in color",
      pos: :adjective
    },
    %{
      word: "velitation",
      definition: "a minor dispute or skirmish; a petty controversy or argument",
      pos: :noun
    },
    %{
      word: "adumbrate",
      definition:
        "to outline or sketch vaguely; to foreshadow; to partially obscure or overshadow",
      pos: :verb
    },
    %{word: "apricity", definition: "the warmth of the sun on a cold winter's day", pos: :noun},
    %{
      word: "coruscate",
      definition: "to flash or sparkle; to be showy or brilliant in display",
      pos: :verb
    },
    %{
      word: "inchoate",
      definition: "just begun and not fully formed or developed; rudimentary; undeveloped",
      pos: :adjective
    },
    %{word: "nescience", definition: "lack of knowledge or awareness; ignorance", pos: :noun},
    %{
      word: "sedulous",
      definition: "showing dedication and diligence; assiduous; persistent in effort",
      pos: :adjective
    }
  ]

  @by_pos Enum.group_by(@all, & &1.pos)

  def all, do: @all

  def random_question do
    correct = Enum.random(@all)
    same_pos = Map.get(@by_pos, correct.pos, []) |> Enum.reject(&(&1.word == correct.word))

    distractors =
      if length(same_pos) >= 3 do
        Enum.take_random(same_pos, 3)
      else
        @all |> Enum.reject(&(&1.word == correct.word)) |> Enum.take_random(3)
      end

    mode = Enum.random([:word_to_def, :def_to_word])
    options = build_options(correct, distractors, mode) |> Enum.shuffle()

    %{correct: correct, mode: mode, options: options}
  end

  defp build_options(correct, distractors, :word_to_def) do
    [%{text: correct.definition, is_correct: true}] ++
      Enum.map(distractors, &%{text: &1.definition, is_correct: false})
  end

  defp build_options(correct, distractors, :def_to_word) do
    [%{text: correct.word, is_correct: true}] ++
      Enum.map(distractors, &%{text: &1.word, is_correct: false})
  end
end
