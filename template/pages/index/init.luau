local html = require("@util/html")
local html_text = require("@util/html_text")
local html_box = require("@util/html_box")
local site_url = require("@util/site_url")
local common_urls = require("@config/common_urls")
local document = require("@components/document")
local button = require("@components/button")
local gallery = require("@components/gallery")
local newsletter_signup = require("@pages/news/newsletter_signup")

local h1 = html_text "h1"
local h2 = html_text "h2"
local p = html_text "p"
local a = html "a"
local p_box = html_box "p"
local link = html "link"
local script = html "script"

return function(
	props: {}
)
	return document {
		site_nav = { current_page = "index" },
		background_name = "cave_looking_out",
		extra_head = {
			link { rel = "stylesheet", href = site_url "assets/style/newsletter_signup.css" },
			link { id = "newsletter-error-page", href = site_url "news/fail" },
			link { id = "newsletter-success-page", href = site_url "news/success" },
			script { defer = true, src = site_url "assets/scripts/newsletter_signup.js" }
		},
		header = {
			h1 "Welcome home.",
			p "Cavey is a laid-back sandbox built around peaceful (but challenging!) cave spelunking.",
			p "Pick gems and ores from incredible caves, layer buffs from metals, gems & cooking, and grow your base everytime you play.",
			p_box {
				"The game is currently in ",
				a {
					href = site_url "dev",
					text = "pre-alpha"
				},
				",  but you can ",
				a {
					href = site_url "news",
					text = "join the newsletter"
				},
				" for updates."
			},
			newsletter_signup {
				placeholder = "Enter your email address",
				action = "Get news updates"
			}
		},
		main = {
			h2 "A new world awaits!",
			p "Reject realism; the fantastical and surreal terrain of Cavey is a blank canvas that's all yours to play with :)",
			p "Beneath a quiet surface, the ground opens into massive chambers lit only by the glow of magma and the glint of crystals. \
				The deeper you go, the rarer the materials... and the more you'll have to plan ahead and balance resources.",

			h2 "Wide, slow-burn progression.",
			p "Cavey gives you plenty to do in bite-sized chunks of progression, linked into a satisfyingly complex web of crafting, \
			    base-building, smithing, farming and cooking.",
			p "Choose the buildout and tools that excite you! Extra durability, wider block range, or special effects like magnetism. \
				Gemstones add fortune effects that boost block drops. Try cooking multiple kinds of food for different temporary \
				buffs on top; extra speed, mining impact, damage absorption, or even carrots that let you see in the dark.",

			gallery {
				images = {
					{ src = site_url "assets/images/galleries/deep_cave.jpg", alt = "A deep cave lit by offscreen magma" },
					{ src = site_url "assets/images/galleries/aerial_cave.jpg", alt = "Looking out from a cave entrance" },
					{ src = site_url "assets/images/galleries/morning_cliff.jpg", alt = "Steep hills bathed in morning sun" }
				}
			},

			h2 "An overhauled building system.",
			p "In Cavey, voxels are 2x smaller at 0.5m, so you can shape fine details with any block type like never before. \
			    Plus, see more of your builds at once with a 1024x1024 play area and infinite world generation.",

			p "Dynamic sun shadows, coloured light sources, and bounce lighting paint every surface in real time. \
			    What's more, multiple objects can fit around each other, all within the same grid space.",

			h2 "Play anywhere, with anyone!",
			p "Bring a couple of friends with multiplayer and get to work digging and building a forever world together.",
			p "Or, play alone on your couch! Steam Deck support is first-class, so you can take your world wherever you go.",

			gallery {
				images = {
					{ src = site_url "assets/images/galleries/morning_lake.jpg", alt = "A lake in the morning light" },
					{ src = site_url "assets/images/galleries/water_reflection.jpg", alt = "Water reflecting a shore and cliff face" },
					{ src = site_url "assets/images/galleries/beach_sunset.jpg", alt = "A beach at sunset" }
				}
			},

			h2 "Engineered all the way down.",
			p_box {
				"Cavey runs on its own, fully custom-built ",
				a {
					href = site_url "dev",
					text = "Cavey Engine"
				},
				" - uniquely designed to handle massive voxel worlds.",
			},
			p_box {
				"Cavey is being developed openly ",
				a {
					href = common_urls.youtube_development_series,
					text = "as part of a YouTube series"
				},
				" and you can ",
				a {
					href = site_url "news",
					text = "get monthly updates to your inbox"
				},
				".",
				button {
					href = site_url "dev",
					text = "View the roadmap"
				}
			}

		}
	}
end
