-- Show each villager with the items they "Love"
SELECT 
  v.name AS villager_name, 
  i.item_name, 
  gp.preference 
FROM villagers v 
JOIN gift_preferences gp 
  ON v.villager_id = gp.npc_id 
JOIN items i 
  ON gp.item_id = i.item_id 
WHERE gp.preference = 'Love'
ORDER BY villager_name, item_name;


-- Show all villagers who dislike or hate "Beer"
SELECT
  v.name AS villager_name,
  i.item_name,
  gp.preference
FROM villagers v
JOIN gift_preferences gp
  ON v.villager_id = gp.npc_id
JOIN items i
  ON gp.item_id = i.item_id
WHERE i.item_name = 'Beer'
  AND gp.preference IN ('Dislike', 'Hate');
  
  
  -- Got no results, do they all enjoy beer?
  SELECT
  v.name AS villager_name,
  gp.preference
FROM villagers v
JOIN gift_preferences gp
  ON v.villager_id = gp.npc_id
JOIN items i
  ON gp.item_id = i.item_id
WHERE i.item_name = 'Beer';


-- Still nothing. Maybe it's not actually called "Beer"?
SELECT * FROM items
WHERE item_name LIKE '%Beer%';

SELECT CONCAT('[', item_name, ']') AS beer_name
FROM items
WHERE item_name LIKE '%Beer%';

-- Discovered that the item was stored as "Beer  "
-- Cleaning up trailing spaces from item names
UPDATE items
SET item_name = TRIM(item_name);


-- After re-running the original query I finally saw that Sebastian hates beer


-- How many loved gifts does each villager have?
SELECT 
  v.name,
  COUNT(CASE WHEN gp.preference = 'Love' THEN 1 END) AS total_loved_items
FROM villagers v
LEFT JOIN gift_preferences gp 
  ON v.villager_id = gp.npc_id
GROUP BY v.villager_id, v.name
ORDER BY total_loved_items DESC;

-- How many of each villager's "Liked" items are universally liked?
-- Who follows universal tags the most? Who has unique taste?
SELECT *,
  ROUND(100.0 * universal_matches / total_likes, 0) AS percentage
FROM 
(
  SELECT 
    v.name, 
    COUNT(CASE WHEN gp.preference = 'Like' THEN 1 END) AS total_likes, 
    COUNT(CASE WHEN gp.preference = 'Like' AND i.gift_tag = 'Universal Like' THEN 1 END) AS universal_matches
  FROM items i 
  JOIN gift_preferences gp ON i.item_id = gp.item_id 
  JOIN villagers v ON gp.npc_id = v.villager_id 
  GROUP BY v.name
) AS universal_liked

ORDER BY percentage DESC;
