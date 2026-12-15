-- FarmDirect sample catalog seed.
-- Inserts or refreshes only the 30 clearly labeled [TEST] Sample products
-- identified by the fixed IDs below. No existing records are deleted.
--
-- To target a specific farmer, replace NULL with that account's profile email.
-- The selected farmer must have role = 'farmer' and an owned farm row.
do $seed$
declare
  v_farmer_email text := null;
  v_farmer_id uuid;
  v_farm_id uuid;
  v_category_count integer;
  v_seeded_count integer;
begin
  select profile.id, farm.id
    into v_farmer_id, v_farm_id
    from public.profiles profile
    join public.farms farm on farm.farmer_id = profile.id
   where profile.role = 'farmer'
     and (v_farmer_email is null or lower(profile.email) = lower(v_farmer_email))
   order by
     case when v_farmer_email is not null then 0 else 1 end,
     profile.created_at desc
   limit 1;

  if v_farmer_id is null or v_farm_id is null then
    raise exception 'No matching farmer profile with an owned farm was found. Set v_farmer_email to an existing farmer account, or register a farmer account and ensure its farm profile exists.';
  end if;

  select count(*)
    into v_category_count
    from public.categories
   where is_active
     and id in (
       'cat-vegetables', 'cat-fruits', 'cat-grains', 'cat-pulses',
       'cat-spices', 'cat-dairy', 'cat-herbs'
     );

  if v_category_count <> 7 then
    raise exception 'Expected all 7 active product categories from migration 002; found %.', v_category_count;
  end if;

  raise notice 'Seeding sample products for farmer % (profile id %), farm id %.',
    (select email from public.profiles where id = v_farmer_id),
    v_farmer_id,
    v_farm_id;

  insert into public.products (
    id, farmer_id, farm_id, category_id, name, description,
    price_per_unit, unit, quantity_available, quantity_reserved,
    min_order_qty, grade, organic_status, pesticide_status, images,
    is_active, is_archived, is_seasonal, is_surplus, avg_rating, review_count
  )
  select
    sample.id,
    v_farmer_id,
    v_farm_id,
    sample.category_id,
    sample.name,
    sample.description,
    sample.price_per_unit,
    sample.unit,
    sample.quantity_available,
    0,
    sample.min_order_qty,
    'a',
    'not_disclosed',
    'not_disclosed',
    array[sample.image_url]::text[],
    true,
    false,
    false,
    false,
    0,
    0
  from (values
    ('f0000000-0000-4000-8000-000000000101'::uuid, 'cat-vegetables', '[TEST] Sample: Farm Tomatoes', 'SAMPLE TEST DATA: Ripe, locally grown tomatoes suitable for salads, curries, and cooking.', 48.00::numeric, 'kg', 180.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000102'::uuid, 'cat-vegetables', '[TEST] Sample: Fresh Spinach', 'SAMPLE TEST DATA: Tender spinach leaves, washed and packed for everyday cooking.', 35.00::numeric, 'bundle', 90.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000103'::uuid, 'cat-vegetables', '[TEST] Sample: Red Potatoes', 'SAMPLE TEST DATA: Firm red potatoes, a versatile choice for roasting, curries, and mash.', 32.00::numeric, 'kg', 250.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000104'::uuid, 'cat-vegetables', '[TEST] Sample: Yellow Onions', 'SAMPLE TEST DATA: Everyday cooking onions with a balanced, savory flavor.', 38.00::numeric, 'kg', 220.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1508747703725-719777637510?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000105'::uuid, 'cat-vegetables', '[TEST] Sample: Orange Carrots', 'SAMPLE TEST DATA: Crisp carrots for fresh salads, soups, and home cooking.', 45.00::numeric, 'kg', 120.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1445282768818-728615cc910a?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000106'::uuid, 'cat-vegetables', '[TEST] Sample: Cauliflower', 'SAMPLE TEST DATA: Whole seasonal cauliflower heads, suitable for roasting or traditional dishes.', 42.00::numeric, 'piece', 75.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1568584711271-1f5e8e4d7f56?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000107'::uuid, 'cat-vegetables', '[TEST] Sample: Green Okra', 'SAMPLE TEST DATA: Fresh green okra pods for stir-fries and Indian home-style recipes.', 55.00::numeric, 'kg', 65.000::numeric, 0.500::numeric, 'https://images.unsplash.com/photo-1604977042946-1eecc30f269e?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000108'::uuid, 'cat-vegetables', '[TEST] Sample: Green Peas', 'SAMPLE TEST DATA: Sweet green peas, available shelled and ready to cook.', 70.00::numeric, 'kg', 80.000::numeric, 0.500::numeric, 'https://images.unsplash.com/photo-1587735243615-c03f25aaff15?auto=format&fit=crop&w=800&q=80'),

    ('f0000000-0000-4000-8000-000000000109'::uuid, 'cat-fruits', '[TEST] Sample: Alphonso Mangoes', 'SAMPLE TEST DATA: Seasonal Alphonso mangoes with a rich aroma and sweet flesh.', 180.00::numeric, 'kg', 100.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000110'::uuid, 'cat-fruits', '[TEST] Sample: Robusta Bananas', 'SAMPLE TEST DATA: Ripe Robusta bananas, sold by the dozen for snacks and breakfast.', 55.00::numeric, 'dozen', 140.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000111'::uuid, 'cat-fruits', '[TEST] Sample: Shimla Apples', 'SAMPLE TEST DATA: Crisp apples from Himachal Pradesh, suitable for snacks and desserts.', 160.00::numeric, 'kg', 95.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000112'::uuid, 'cat-fruits', '[TEST] Sample: Nagpur Oranges', 'SAMPLE TEST DATA: Juicy Nagpur oranges with a bright citrus flavor.', 75.00::numeric, 'kg', 110.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1547514701-42782101795e?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000113'::uuid, 'cat-fruits', '[TEST] Sample: Ripe Papaya', 'SAMPLE TEST DATA: Whole ripe papaya, great for breakfast, smoothies, or fruit bowls.', 48.00::numeric, 'kg', 60.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1517282009859-f000ec3b26fe?auto=format&fit=crop&w=800&q=80'),

    ('f0000000-0000-4000-8000-000000000114'::uuid, 'cat-grains', '[TEST] Sample: Aged Basmati Rice', 'SAMPLE TEST DATA: Long-grain aged basmati rice for pulao, biryani, and everyday meals.', 105.00::numeric, 'kg', 500.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1586201375761-83865001e31c?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000115'::uuid, 'cat-grains', '[TEST] Sample: Whole Wheat Atta', 'SAMPLE TEST DATA: Stone-ground whole wheat flour for chapatis and home baking.', 52.00::numeric, 'kg', 350.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000116'::uuid, 'cat-grains', '[TEST] Sample: Yellow Maize', 'SAMPLE TEST DATA: Cleaned yellow maize kernels for household cooking and meal preparation.', 34.00::numeric, 'kg', 280.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1551754655-cd27e38d2076?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000117'::uuid, 'cat-grains', '[TEST] Sample: Foxtail Millet', 'SAMPLE TEST DATA: Whole foxtail millet grains for porridge, upma, and traditional recipes.', 88.00::numeric, 'kg', 160.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?auto=format&fit=crop&w=800&q=80'),

    ('f0000000-0000-4000-8000-000000000118'::uuid, 'cat-pulses', '[TEST] Sample: Toor Dal', 'SAMPLE TEST DATA: Split pigeon peas, a pantry staple for dal and sambar.', 145.00::numeric, 'kg', 240.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1515543904379-3d757afe72e4?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000119'::uuid, 'cat-pulses', '[TEST] Sample: Kabuli Chickpeas', 'SAMPLE TEST DATA: Whole chickpeas for chana masala, salads, and roasting.', 110.00::numeric, 'kg', 210.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1515543904379-3d757afe72e4?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000120'::uuid, 'cat-pulses', '[TEST] Sample: Green Moong Dal', 'SAMPLE TEST DATA: Whole green gram for sprouts, khichdi, and dal recipes.', 125.00::numeric, 'kg', 175.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1515543904379-3d757afe72e4?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000121'::uuid, 'cat-pulses', '[TEST] Sample: Red Kidney Beans', 'SAMPLE TEST DATA: Dried kidney beans for rajma curry and hearty meals.', 135.00::numeric, 'kg', 145.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1515543904379-3d757afe72e4?auto=format&fit=crop&w=800&q=80'),

    ('f0000000-0000-4000-8000-000000000122'::uuid, 'cat-spices', '[TEST] Sample: Ground Turmeric', 'SAMPLE TEST DATA: Finely ground turmeric for seasoning, curries, and marinades.', 260.00::numeric, 'kg', 90.000::numeric, 0.100::numeric, 'https://images.unsplash.com/photo-1615485500704-8e990f9900f7?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000123'::uuid, 'cat-spices', '[TEST] Sample: Malabar Black Pepper', 'SAMPLE TEST DATA: Whole black peppercorns with a bold aroma for everyday seasoning.', 780.00::numeric, 'kg', 55.000::numeric, 0.100::numeric, 'https://images.unsplash.com/photo-1599909631799-6bf1bfa7abd6?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000124'::uuid, 'cat-spices', '[TEST] Sample: Green Cardamom', 'SAMPLE TEST DATA: Fragrant whole green cardamom pods for chai, sweets, and cooking.', 1150.00::numeric, 'kg', 35.000::numeric, 0.050::numeric, 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000125'::uuid, 'cat-spices', '[TEST] Sample: Dried Red Chillies', 'SAMPLE TEST DATA: Dried red chillies for adding color and heat to home cooking.', 320.00::numeric, 'kg', 70.000::numeric, 0.100::numeric, 'https://images.unsplash.com/photo-1588252303782-cb80119abd6d?auto=format&fit=crop&w=800&q=80'),

    ('f0000000-0000-4000-8000-000000000126'::uuid, 'cat-dairy', '[TEST] Sample: Fresh Cow Milk', 'SAMPLE TEST DATA: Fresh cow milk listing. Check seller handling and delivery details before ordering.', 62.00::numeric, 'litre', 80.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1563636619-e9143da7973b?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000127'::uuid, 'cat-dairy', '[TEST] Sample: Fresh Paneer', 'SAMPLE TEST DATA: Fresh paneer for curries, grilling, and stir-fries.', 340.00::numeric, 'kg', 35.000::numeric, 0.250::numeric, 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000128'::uuid, 'cat-dairy', '[TEST] Sample: Plain Curd', 'SAMPLE TEST DATA: Plain set curd for meals, marinades, and cooling drinks.', 85.00::numeric, 'kg', 45.000::numeric, 0.500::numeric, 'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=800&q=80'),

    ('f0000000-0000-4000-8000-000000000129'::uuid, 'cat-herbs', '[TEST] Sample: Fresh Coriander', 'SAMPLE TEST DATA: Fresh coriander leaves for garnishing, chutneys, and seasoning.', 18.00::numeric, 'bundle', 100.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1506807803488-8eafc15323f9?auto=format&fit=crop&w=800&q=80'),
    ('f0000000-0000-4000-8000-000000000130'::uuid, 'cat-herbs', '[TEST] Sample: Garden Mint', 'SAMPLE TEST DATA: Aromatic mint leaves for chutneys, tea, salads, and drinks.', 20.00::numeric, 'bundle', 85.000::numeric, 1.000::numeric, 'https://images.unsplash.com/photo-1628556270448-4d4e4148e1b1?auto=format&fit=crop&w=800&q=80')
  ) as sample (
    id, category_id, name, description, price_per_unit, unit,
    quantity_available, min_order_qty, image_url
  )
  on conflict (id) do update set
    farmer_id = excluded.farmer_id,
    farm_id = excluded.farm_id,
    category_id = excluded.category_id,
    name = excluded.name,
    description = excluded.description,
    price_per_unit = excluded.price_per_unit,
    unit = excluded.unit,
    quantity_available = greatest(excluded.quantity_available, public.products.quantity_reserved),
    min_order_qty = excluded.min_order_qty,
    grade = excluded.grade,
    organic_status = excluded.organic_status,
    pesticide_status = excluded.pesticide_status,
    images = excluded.images,
    is_active = true,
    is_archived = false,
    is_seasonal = false,
    is_surplus = false,
    avg_rating = 0,
    review_count = 0,
    updated_at = now()
  where public.products.name like '[TEST] Sample:%';

  get diagnostics v_seeded_count = row_count;
  if v_seeded_count <> 30 then
    raise exception 'Expected to insert or refresh 30 sample records; processed %. A fixed sample ID may conflict with a non-test product, so no changes were committed.', v_seeded_count;
  end if;

  raise notice 'Successfully inserted or refreshed % [TEST] Sample products.', v_seeded_count;
end
$seed$;

-- Read-only result check: should return 30 rows, all active and not archived.
select category_id, count(*) as sample_product_count
from public.products
where id between
  'f0000000-0000-4000-8000-000000000101'::uuid
  and 'f0000000-0000-4000-8000-000000000130'::uuid
  and name like '[TEST] Sample:%'
  and is_active
  and not is_archived
group by category_id
order by category_id;
