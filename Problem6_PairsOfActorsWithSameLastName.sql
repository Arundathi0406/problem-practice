-- List all pairs of actors who share the same last name. Display the actor_id and first_name of both actors in each pair, and sort the results first by last_name and then by first_name to group and order the pairs clearly.
-- Write Query Here
SELECT a.actor_id AS actor_id1, 
       a.first_name AS first_name1, 
       b.actor_id AS actor_id2, 
       b.first_name AS first_name2 
       
FROM actor a
JOIN actor b 
  ON a.last_name = b.last_name 
  AND a.actor_id < b.actor_id
ORDER BY a.last_name, a.first_name;