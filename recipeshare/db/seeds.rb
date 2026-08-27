# Seed data for RecipeShare
# Creates demo users, recipes, ingredients, categories, and comments.
# Safe to run multiple times (idempotent via find_or_create_by).

puts "🌱 Seeding database…"

# ── Users ──────────────────────────────────────────────────────
cenius = User.find_or_create_by!(email: "cenius@cenius.ai") do |u|
  u.name = "Cenius"
  u.password = "cenius"
  u.password_confirmation = "cenius"
end

alex = User.find_or_create_by!(email: "alex@example.com") do |u|
  u.name = "Alex Chen"
  u.password = "password123"
  u.password_confirmation = "password123"
end

maria = User.find_or_create_by!(email: "maria@example.com") do |u|
  u.name = "Maria Rodriguez"
  u.password = "password123"
  u.password_confirmation = "password123"
end

james = User.find_or_create_by!(email: "james@example.com") do |u|
  u.name = "James Okafor"
  u.password = "password123"
  u.password_confirmation = "password123"
end

sofia = User.find_or_create_by!(email: "sofia@example.com") do |u|
  u.name = "Sofia Lindström"
  u.password = "password123"
  u.password_confirmation = "password123"
end

puts "  ✅ Users created: #{User.count}"

# ── Categories ─────────────────────────────────────────────────
category_names = %w[Breakfast Lunch Dinner Dessert Appetizer Soup\ &\ Stew Salad Baking Quick\ &\ Easy Vegetarian Seafood Grilling]

cat = ->(name) { Category.find_or_create_by!(name: name) }

breakfast    = cat.call("Breakfast")
lunch        = cat.call("Lunch")
dinner       = cat.call("Dinner")
dessert      = cat.call("Dessert")
appetizer    = cat.call("Appetizer")
soup_stew    = cat.call("Soup & Stew")
salad_cat    = cat.call("Salad")
baking       = cat.call("Baking")
quick_easy   = cat.call("Quick & Easy")
vegetarian   = cat.call("Vegetarian")
seafood      = cat.call("Seafood")
grilling     = cat.call("Grilling")

puts "  ✅ Categories created: #{Category.count}"

# ── Ingredients ─────────────────────────────────────────────────
ingredient_names = [
  "all-purpose flour", "granulated sugar", "brown sugar", "powdered sugar",
  "butter", "vegetable oil", "olive oil", "eggs", "whole milk", "heavy cream",
  "vanilla extract", "baking powder", "baking soda", "salt", "black pepper",
  "garlic", "onion", "yellow onion", "red onion", "shallot",
  "chicken breast", "chicken thighs", "ground beef", "pork shoulder", "bacon",
  "salmon fillet", "shrimp", "cod", "canned tomatoes", "tomato paste",
  "soy sauce", "rice vinegar", "sesame oil", "fish sauce", "worcestershire sauce",
  "honey", "maple syrup", "dark chocolate", "cocoa powder", "cinnamon",
  "nutmeg", "ginger", "cumin", "paprika", "dried oregano",
  "fresh basil", "fresh cilantro", "fresh parsley", "lemons", "limes",
  "carrots", "celery", "bell pepper", "broccoli", "spinach",
  "potatoes", "sweet potatoes", "rice", "pasta", "bread crumbs",
  "parmesan cheese", "cheddar cheese", "cream cheese", "sour cream", "Greek yogurt",
  "chicken stock", "vegetable stock", "red wine", "white wine", "dijon mustard",
  "capers", "anchovy paste", "red pepper flakes", "bay leaves", "thyme",
  "rosemary", "lemon zest", "orange zest", "almonds", "walnuts",
  "pine nuts", "bread flour", "active dry yeast", "cornstarch", "coconut milk",
  "curry powder", "turmeric", "garam masala", "cardamom", "chili powder",
  "kidney beans", "chickpeas", "black beans", "lentils", "tofu",
  "eggplant", "zucchini", "mushrooms", "green beans", "corn",
  "avocado", "cherry tomatoes", "cucumber", "romaine lettuce", "arugula",
  "cauliflower", "water", "lemon juice"
]

ing = ->(name) { Ingredient.find_or_create_by!(name: name) }

ingredient_names.each { |n| ing.call(n) }

puts "  ✅ Ingredients created: #{Ingredient.count}"

# ── Helper to create a recipe ──────────────────────────────────
make_recipe = ->(user:, title:, description:, instructions:, image_url:, categories:, ingredients:) {
  recipe = Recipe.find_or_create_by!(title: title) do |r|
    r.user = user
    r.description = description
    r.instructions = instructions
    r.image_url = image_url
  end

  categories.each do |c|
    RecipeCategory.find_or_create_by!(recipe: recipe, category: c)
  end

  ingredients.each do |ingredient, qty, unit|
    RecipeIngredient.find_or_create_by!(recipe: recipe, ingredient: ingredient) do |ri|
      ri.quantity = qty
      ri.unit = unit
    end
  end

  recipe
}

# ── Recipes ─────────────────────────────────────────────────────
puts "  Creating recipes…"

r1 = make_recipe.call(
  user: maria,
  title: "Classic Chicken Tikka Masala",
  description: "Tender marinated chicken pieces in a rich, creamy tomato-spice sauce. This restaurant-style curry is easier than you think and tastes even better the next day.",
  instructions: "1. Combine yogurt, garam masala, turmeric, cumin, chili powder, and lemon juice in a bowl. Add cubed chicken thighs and marinate for at least 2 hours or overnight.\n\n2. Thread chicken onto skewers and grill or broil on high for 12–15 minutes, turning once, until charred at the edges and cooked through.\n\n3. Meanwhile, heat butter in a large pan over medium heat. Sauté diced onion until soft and golden, about 8 minutes. Add minced garlic and grated ginger; cook 1 minute until fragrant.\n\n4. Stir in tomato paste, garam masala, cumin, paprika, and turmeric. Cook for 2 minutes, stirring constantly. Add canned tomatoes, breaking them up with a wooden spoon, and simmer for 15 minutes until thickened.\n\n5. Stir in heavy cream and simmer gently for 5 minutes. Add the grilled chicken pieces and any collected juices. Season with salt and a pinch of sugar to balance.\n\n6. Serve over steamed basmati rice, garnished with fresh cilantro and a wedge of lemon.",
  image_url: "https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=800&q=80",
  categories: [dinner, quick_easy],
  ingredients: [
    [ing.call("chicken thighs"), 680, "g"],
    [ing.call("Greek yogurt"), 240, "ml"],
    [ing.call("garam masala"), 14, "g"],
    [ing.call("turmeric"), 5, "g"],
    [ing.call("cumin"), 5, "g"],
    [ing.call("chili powder"), 3, "g"],
    [ing.call("lemon juice"), 30, "ml"],
    [ing.call("butter"), 30, "g"],
    [ing.call("yellow onion"), 1, "large"],
    [ing.call("garlic"), 4, "cloves"],
    [ing.call("ginger"), 15, "g"],
    [ing.call("tomato paste"), 30, "g"],
    [ing.call("canned tomatoes"), 400, "g"],
    [ing.call("heavy cream"), 240, "ml"],
    [ing.call("fresh cilantro"), 15, "g"],
    [ing.call("lemon"), 1, "whole"],
    [ing.call("rice"), 300, "g"],
  ]
)

r2 = make_recipe.call(
  user: alex,
  title: "Sourdough Bread from Scratch",
  description: "A properly fermented, crusty artisan sourdough loaf with an open crumb and deep tang. This is the one recipe every home baker should master — patience is the main ingredient.",
  instructions: "1. Feed your starter: mix 25g starter, 50g bread flour, and 50g water. Let sit at room temperature for 4–6 hours until doubled and bubbly.\n\n2. Autolyse: in a large bowl, combine 500g bread flour, 350g warm water, and 100g active starter. Mix until no dry flour remains. Cover and rest 30 minutes.\n\n3. Add 10g salt and 25g water to the dough. Squeeze and fold until fully incorporated. Cover and begin bulk fermentation: stretch and fold every 30 minutes for the first 2 hours, then let rest undisturbed for 2 more hours at room temperature.\n\n4. Turn dough onto a lightly floured surface and shape into a tight boule. Place seam-side up in a floured banneton or bowl lined with a floured towel. Cover and cold-proof in the refrigerator for 12–16 hours.\n\n5. Preheat oven to 500°F (260°C) with a Dutch oven inside for 45 minutes. Turn the cold dough onto parchment paper, score the top with a sharp blade, and carefully lower into the hot Dutch oven. Cover and bake 20 minutes, then remove the lid, reduce heat to 450°F (230°C), and bake 25 more minutes until deeply golden.\n\n6. Cool completely on a wire rack — at least 1 hour — before slicing. The crumb continues to set as it cools.",
  image_url: "https://images.unsplash.com/photo-1549931319-a54579f28c33?w=800&q=80",
  categories: [baking, breakfast],
  ingredients: [
    [ing.call("bread flour"), 500, "g"],
    [ing.call("water"), 350, "ml"],
    [ing.call("salt"), 10, "g"],
  ]
)

r3 = make_recipe.call(
  user: sofia,
  title: "Swedish Cardamom Buns (Kardemummabullar)",
  description: "Soft, buttery twisted buns perfumed with freshly ground cardamom and finished with a glossy sugar syrup. A Scandinavian fika essential that fills the kitchen with the most wonderful aroma.",
  instructions: "1. Warm 250ml whole milk to lukewarm (about 37°C). Dissolve 7g active dry yeast and a pinch of sugar into the milk. Let stand 5 minutes until foamy.\n\n2. In a stand mixer, combine 500g all-purpose flour, 75g granulated sugar, 8g freshly ground cardamom (grind the seeds yourself — it makes all the difference), and 5g salt.\n\n3. Add the yeast mixture and 1 egg to the dry ingredients. Knead with the dough hook for 5 minutes. Add 75g softened butter, cut into cubes, and knead for another 8 minutes until the dough is smooth, elastic, and pulls away from the bowl.\n\n4. Cover and let rise in a warm place for 1–1.5 hours until doubled.\n\n5. Make the filling: cream together 100g softened butter, 50g brown sugar, and 10g freshly ground cardamom.\n\n6. Roll the dough into a large rectangle (about 40×50 cm). Spread the filling evenly over half the dough, then fold the unfilled half over like closing a book. Cut into 2.5 cm wide strips, then twist each strip and coil into a knot, tucking the ends underneath.\n\n7. Place on lined baking sheets, cover, and let rise for 45 minutes. Brush with beaten egg and sprinkle with pearl sugar. Bake at 200°C (400°F) for 12–14 minutes until golden. Brush hot buns with sugar syrup for a glossy finish.",
  image_url: "https://images.unsplash.com/photo-1558961363-fa8fdf82db35?w=800&q=80",
  categories: [baking, breakfast, dessert],
  ingredients: [
    [ing.call("all-purpose flour"), 500, "g"],
    [ing.call("whole milk"), 250, "ml"],
    [ing.call("granulated sugar"), 75, "g"],
    [ing.call("butter"), 175, "g"],
    [ing.call("brown sugar"), 50, "g"],
    [ing.call("cardamom"), 18, "g"],
    [ing.call("eggs"), 2, "large"],
    [ing.call("active dry yeast"), 7, "g"],
    [ing.call("salt"), 5, "g"],
  ]
)

r4 = make_recipe.call(
  user: james,
  title: "Jollof Rice with Fried Plantains",
  description: "The iconic West African one-pot rice dish — smoky, deeply savory, with a gentle heat that builds. Every Nigerian family has their own version; this one is mine.",
  instructions: "1. Blend 4 ripe tomatoes, 1 red bell pepper, 1 scotch bonnet pepper (seeds removed for less heat), 1 onion, and a thumb of ginger into a smooth purée.\n\n2. Heat vegetable oil in a heavy-bottomed pot over medium-high heat. Sauté 1 diced onion until translucent, about 5 minutes. Add 2 tbsp tomato paste and fry for 3 minutes until darkened.\n\n3. Pour in the blended tomato mixture and cook, stirring occasionally, until the water evaporates and the sauce reduces to a thick paste — about 25 minutes. The oil should separate and pool on top.\n\n4. Season with thyme, curry powder, bay leaves, and salt. Add 2 cups of washed long-grain rice and stir to coat every grain. Pour in 2.5 cups of chicken stock, bring to a boil, then cover tightly with foil and a lid. Reduce heat to low and cook for 20 minutes without opening.\n\n5. Check — the rice should be tender and have absorbed all the liquid. Fluff with a fork, cover again for 5 minutes off the heat.\n\n6. For the plantains: slice ripe plantains diagonally and shallow-fry in vegetable oil until deep golden on both sides. Serve alongside the jollof rice.",
  image_url: "https://images.unsplash.com/photo-1604329760661-e71dc83f8d5a?w=800&q=80",
  categories: [dinner],
  ingredients: [
    [ing.call("rice"), 400, "g"],
    [ing.call("vegetable oil"), 60, "ml"],
    [ing.call("canned tomatoes"), 400, "g"],
    [ing.call("tomato paste"), 30, "g"],
    [ing.call("red onion"), 2, "medium"],
    [ing.call("bell pepper"), 1, "large"],
    [ing.call("ginger"), 15, "g"],
    [ing.call("garlic"), 3, "cloves"],
    [ing.call("thyme"), 3, "g"],
    [ing.call("curry powder"), 5, "g"],
    [ing.call("bay leaves"), 2, "whole"],
    [ing.call("chicken stock"), 600, "ml"],
    [ing.call("salt"), 5, "g"],
  ]
)

r5 = make_recipe.call(
  user: maria,
  title: "Mango Coconut Chia Pudding",
  description: "A make-ahead breakfast that tastes like dessert but is packed with fiber, omega-3s, and protein. Layer it in jars for a grab-and-go morning treat.",
  instructions: "1. In a bowl, whisk together 400ml full-fat coconut milk, 50g chia seeds, 30ml maple syrup, and 5ml vanilla extract until well combined. Let sit for 5 minutes, then whisk again to break up any clumps.\n\n2. Cover and refrigerate for at least 4 hours or overnight until the chia seeds have absorbed the liquid and the pudding is thick and creamy.\n\n3. Dice 2 ripe mangoes into small cubes. Purée half the mango with a squeeze of lime juice for a smooth layer.\n\n4. To assemble: layer the coconut chia pudding, mango purée, and fresh mango cubes in glasses or jars. Top with toasted coconut flakes and a few mint leaves.\n\n5. Store covered in the refrigerator for up to 4 days — the flavors actually improve after a day.",
  image_url: "https://images.unsplash.com/photo-1590301157890-4810ed352733?w=800&q=80",
  categories: [breakfast, dessert, vegetarian],
  ingredients: [
    [ing.call("coconut milk"), 400, "ml"],
    [ing.call("maple syrup"), 30, "ml"],
    [ing.call("vanilla extract"), 5, "ml"],
    [ing.call("limes"), 1, "whole"],
  ]
)

r6 = make_recipe.call(
  user: alex,
  title: "Perfect Pan-Seared Salmon with Lemon Butter",
  description: "Crispy skin, tender medium-rare center, and a browned-butter lemon pan sauce — all in under 20 minutes. This is the salmon recipe that converted me from a salmon skeptic into making it weekly.",
  instructions: "1. Remove salmon fillets from the fridge 15 minutes before cooking. Pat them completely dry with paper towels. Season generously with salt and black pepper on both sides.\n\n2. Heat a stainless steel or cast-iron skillet over medium-high heat. Add 1 tbsp olive oil and let it shimmer. Place salmon skin-side down and press gently with a spatula for the first 10 seconds so the skin makes full contact.\n\n3. Cook skin-side down for 5–6 minutes without moving — the skin will release naturally when it's crisp. Flip and cook for 2 minutes on the flesh side, then add 2 tbsp butter, 2 crushed garlic cloves, and a few thyme sprigs to the pan.\n\n4. Baste the salmon with the foaming butter for 30 seconds. Squeeze half a lemon over the fish, then transfer to plates. Spoon the pan sauce over the top and serve immediately.",
  image_url: "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=800&q=80",
  categories: [dinner, seafood, quick_easy],
  ingredients: [
    [ing.call("salmon fillet"), 450, "g"],
    [ing.call("olive oil"), 15, "ml"],
    [ing.call("butter"), 30, "g"],
    [ing.call("garlic"), 2, "cloves"],
    [ing.call("lemon"), 0.5, "whole"],
    [ing.call("thyme"), 3, "sprigs"],
    [ing.call("salt"), 3, "g"],
    [ing.call("black pepper"), 2, "g"],
  ]
)

r7 = make_recipe.call(
  user: sofia,
  title: "Creamy Mushroom Risotto",
  description: "Silky, rich risotto with mixed wild mushrooms and a generous amount of parmesan. Yes, you have to stir it constantly — that's the meditation, not the chore.",
  instructions: "1. Warm 1L of vegetable stock in a saucepan and keep it at a bare simmer.\n\n2. In a wide, heavy pan, heat 2 tbsp olive oil over medium-high heat. Add 400g sliced mixed mushrooms (shiitake, cremini, oyster) and cook without stirring for 2 minutes to let them brown. Then stir and cook until golden and all moisture has evaporated, about 6 minutes. Season with salt and thyme, then transfer to a plate.\n\n3. In the same pan, add 1 tbsp butter and 1 finely diced shallot. Cook gently for 3 minutes until translucent. Add 300g arborio rice and stir for 2 minutes until the grains are hot and lightly toasted.\n\n4. Pour in 120ml dry white wine and stir until absorbed. Begin adding warm stock one ladleful at a time, stirring frequently and waiting until each addition is mostly absorbed before adding the next.\n\n5. After about 18 minutes, the rice should be tender with a slight al-dente bite. Stir in the sautéed mushrooms, 50g grated parmesan, and 1 tbsp cold butter. Beat vigorously for 30 seconds to create the creamy mantecatura. Season to taste and serve immediately on warm plates.",
  image_url: "https://images.unsplash.com/photo-1476124369491-e7addf5db371?w=800&q=80",
  categories: [dinner, vegetarian],
  ingredients: [
    [ing.call("rice"), 300, "g"],
    [ing.call("mushrooms"), 400, "g"],
    [ing.call("olive oil"), 30, "ml"],
    [ing.call("butter"), 30, "g"],
    [ing.call("shallot"), 1, "large"],
    [ing.call("white wine"), 120, "ml"],
    [ing.call("vegetable stock"), 1000, "ml"],
    [ing.call("parmesan cheese"), 50, "g"],
    [ing.call("thyme"), 3, "g"],
    [ing.call("salt"), 5, "g"],
  ]
)

r8 = make_recipe.call(
  user: james,
  title: "Ultimate Chocolate Lava Cake",
  description: "A molten-centered dark chocolate cake that flows dramatically when you break into it. Deceptively simple — the batter can be made ahead and refrigerated until you're ready to bake.",
  instructions: "1. Preheat oven to 220°C (425°F). Butter six 175ml ramekins and dust with cocoa powder, tapping out the excess.\n\n2. Melt 170g dark chocolate (at least 60% cocoa) and 115g butter together in a heatproof bowl set over simmering water, stirring until smooth. Remove from heat and let cool slightly.\n\n3. In a stand mixer, whisk 2 whole eggs plus 2 egg yolks with 60g granulated sugar on high speed for 4 minutes until thick, pale, and tripled in volume. The ribbon stage is crucial — when you lift the whisk, the batter should fall in thick ribbons that hold their shape for a moment.\n\n4. Fold the melted chocolate mixture into the eggs in three additions, being gentle to preserve the air. Sift 30g all-purpose flour and a pinch of salt over the top and fold just until no streaks remain.\n\n5. Divide batter among ramekins (about 100ml each). At this point you can refrigerate for up to 8 hours.\n\n6. Bake for exactly 12 minutes — the edges should be set and the center should jiggle slightly when shaken. Let rest for 30 seconds, then run a knife around the edge and invert onto plates. Serve immediately with vanilla ice cream.",
  image_url: "https://images.unsplash.com/photo-1624353365286-3f8d62daad51?w=800&q=80",
  categories: [dessert, baking],
  ingredients: [
    [ing.call("dark chocolate"), 170, "g"],
    [ing.call("butter"), 115, "g"],
    [ing.call("eggs"), 2, "large"],
    [ing.call("granulated sugar"), 60, "g"],
    [ing.call("all-purpose flour"), 30, "g"],
    [ing.call("cocoa powder"), 10, "g"],
    [ing.call("salt"), 1, "g"],
  ]
)

r9 = make_recipe.call(
  user: cenius,
  title: "Roasted Cauliflower Tacos with Chipotle Crema",
  description: "Crispy-edged, spice-roasted cauliflower florets tucked into warm corn tortillas with pickled red onions and a smoky chipotle crema. These vegetarian tacos have converted more than a few carnivores at my table.",
  instructions: "1. Preheat oven to 220°C (425°F). Cut a large head of cauliflower into bite-sized florets. Toss with olive oil, smoked paprika, cumin, garlic powder, and salt. Spread on a baking sheet in a single layer (use two sheets if needed — crowding steams instead of roasts).\n\n2. Roast for 25–30 minutes, flipping halfway, until deeply browned at the edges and tender inside.\n\n3. Meanwhile, make the quick-pickled onions: thinly slice a red onion and cover with lime juice, a pinch of salt, and a pinch of sugar. Massage with your hands for 30 seconds and let sit at room temperature while everything else comes together.\n\n4. Make the chipotle crema: blend sour cream, a chopped chipotle pepper in adobo (plus a teaspoon of the sauce), lime juice, and salt until smooth.\n\n5. Warm corn tortillas in a dry skillet. Fill each with roasted cauliflower, pickled onions, sliced avocado, fresh cilantro, and a generous drizzle of chipotle crema. Serve with lime wedges.",
  image_url: "https://images.unsplash.com/photo-1552332386-f8dd00dc2f85?w=800&q=80",
  categories: [dinner, vegetarian, quick_easy],
  ingredients: [
    [ing.call("cauliflower"), 1, "large head"],
    [ing.call("olive oil"), 30, "ml"],
    [ing.call("cumin"), 5, "g"],
    [ing.call("paprika"), 5, "g"],
    [ing.call("garlic"), 2, "cloves"],
    [ing.call("red onion"), 1, "medium"],
    [ing.call("limes"), 2, "whole"],
    [ing.call("sour cream"), 120, "ml"],
    [ing.call("fresh cilantro"), 15, "g"],
    [ing.call("avocado"), 1, "large"],
    [ing.call("salt"), 5, "g"],
  ]
)

r10 = make_recipe.call(
  user: alex,
  title: "Classic French Onion Soup",
  description: "A bistro classic: deeply caramelized onions in a rich beef broth, topped with a crusty baguette slice and a blanket of melted Gruyère. The key is patience — those onions need a full hour to reach their sweet, mahogany potential.",
  instructions: "1. Slice 1.5kg of yellow onions thinly and uniformly — a mandoline helps here. In a large heavy pot over medium heat, melt 60g butter with 2 tbsp olive oil. Add all the onions and a big pinch of salt. Stir to coat.\n\n2. Cook the onions, stirring every 5 minutes or so, for 50–60 minutes. As they release moisture, then slowly brown, you'll need to scrape the fond (the brown bits on the bottom) into the onions. If they start to scorch, lower the heat and add a splash of water.\n\n3. When the onions are deeply mahogany and reduced to about a quarter of their original volume, add 3 minced garlic cloves and cook 1 minute. Sprinkle 1 tbsp all-purpose flour over the onions and stir for 2 minutes to cook the flour taste out.\n\n4. Deglaze with 120ml dry white wine, scraping up every bit of fond. Add 1.5L beef stock, 2 bay leaves, and a few thyme sprigs. Simmer gently for 25 minutes. Season with salt, pepper, and a small splash of brandy if you have it.\n\n5. Ladle into oven-safe bowls. Float a toasted baguette slice on each, pile generously with grated Gruyère, and broil until bubbly and browned in spots, 3–5 minutes. Serve immediately — and warn everyone the bowls are molten hot.",
  image_url: "https://images.unsplash.com/photo-1547592166-23ac45744acd?w=800&q=80",
  categories: [soup_stew, lunch],
  ingredients: [
    [ing.call("yellow onion"), 1500, "g"],
    [ing.call("butter"), 60, "g"],
    [ing.call("olive oil"), 30, "ml"],
    [ing.call("garlic"), 3, "cloves"],
    [ing.call("all-purpose flour"), 15, "g"],
    [ing.call("white wine"), 120, "ml"],
    [ing.call("chicken stock"), 1500, "ml"],
    [ing.call("bay leaves"), 2, "whole"],
    [ing.call("thyme"), 3, "sprigs"],
    [ing.call("cheddar cheese"), 100, "g"],
    [ing.call("salt"), 5, "g"],
  ]
)

puts "  ✅ Recipes created: #{Recipe.count}"

# ── Comments ────────────────────────────────────────────────────
puts "  Creating comments…"

Comment.find_or_create_by!(user: sofia, recipe: r1, body: "Made this last night and it was restaurant-quality! The marinade is key — I let it go overnight and the flavor was incredible.")
Comment.find_or_create_by!(user: james, recipe: r1, body: "Any tips for making this dairy-free? Thinking of trying coconut cream instead of heavy cream.")
Comment.find_or_create_by!(user: maria, recipe: r1, body: "James — coconut cream works beautifully! Just use full-fat and add it at the very end off the heat so it doesn't curdle.")

Comment.find_or_create_by!(user: maria, recipe: r2, body: "That crust looks perfect! How long did you maintain your starter before getting results like this?")
Comment.find_or_create_by!(user: alex, recipe: r2, body: "About 3 weeks of daily feedings before it was strong enough. The cold proof in the fridge is what really develops the flavor though.")

Comment.find_or_create_by!(user: cenius, recipe: r3, body: "These are absolutely gorgeous. Cardamom is so underrated in baking — thanks for highlighting it!")
Comment.find_or_create_by!(user: sofia, recipe: r3, body: "Thank you! Freshly ground cardamom seeds (not pre-ground powder) really do make all the difference.")

Comment.find_or_create_by!(user: alex, recipe: r4, body: "I've heard about jollof rice for years and finally tried it. This is incredible — the smoky flavor and the plantains together are perfect.")
Comment.find_or_create_by!(user: james, recipe: r4, body: "Welcome to the jollof club! The key is letting that tomato paste really fry — don't rush that step.")

Comment.find_or_create_by!(user: james, recipe: r5, body: "Perfect meal prep breakfast. I make a batch of four jars every Sunday.")
Comment.find_or_create_by!(user: sofia, recipe: r6, body: "That crispy skin technique is flawless. Finally got it right after years of soggy salmon.")
Comment.find_or_create_by!(user: cenius, recipe: r7, body: "The mantecatura step with cold butter at the end is a game-changer. So silky.")
Comment.find_or_create_by!(user: maria, recipe: r8, body: "Made these for a dinner party and they were a showstopper. The 12-minute bake time is exact — don't go over!")
Comment.find_or_create_by!(user: alex, recipe: r9, body: "Even my steak-loving husband asked for seconds. The pickled onions make it.")
Comment.find_or_create_by!(user: sofia, recipe: r10, body: "The one-hour caramelization is so worth it. Nothing beats real French onion soup on a cold evening.")

puts "  ✅ Comments created: #{Comment.count}"

puts ""
puts "🎉 Seeding complete!"
puts "   #{User.count} users | #{Recipe.count} recipes | #{Category.count} categories"
puts "   #{Ingredient.count} ingredients | #{RecipeIngredient.count} recipe-ingredient links"
puts "   #{Comment.count} comments"
puts ""
puts "   Demo login: cenius@cenius.ai / cenius"
