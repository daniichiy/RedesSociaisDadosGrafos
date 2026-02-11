MERGE (:User {id: 1, name: "Dani", email: "dani@gmail.com"})
MERGE (:User {id: 2, name: "Phil Collins", email: "phil@gmail.com"})
MERGE (:User {id: 3, name: "Joan Osborne", email: "joan@gmail.com"})
MERGE (:User {id: 4, name: "Peter Cetera", email: "peter@gmail.com"})


MERGE (:Post {id: 101, title: "What if G was one of us?", text: "Just a slob like one of us, just a stranger on the bus"})
MERGE (:Post {id: 102, title: "So take a look at me now", text: "Well, there is just an empty space"})
MERGE (:Post {id: 103, title: "I wanna have you hear me sayin", text: "No one needs you more than I need you"})

MERGE (:Group {id: 1, title: "Group1"})
MERGE (:Group {id: 2, title: "Group2"})
MERGE (:Group {id: 3, title: "Group3"});

//CONSTRAINTS
CREATE CONSTRAINT user_id IF NOT EXISTS
FOR (u:User)
REQUIRE u.id IS UNIQUE;

CREATE CONSTRAINT post_id IF NOT EXISTS
FOR (p:Post)
REQUIRE p.id IS UNIQUE;

CREATE CONSTRAINT user_email IF NOT EXISTS
FOR (u:User)
REQUIRE u.email IS NOT NULL;


//relationships - FOLLOWS
MATCH (u:User {id: 1}), (u2:User {id: 2})
MERGE (u)-[:FOLLOWS]->(u2);

MATCH (u:User {id: 1}), (u2:User {id: 4})
MERGE (u)-[:FOLLOWS]->(u2);

MATCH (u:User {id: 3}), (u2:User {id: 2})
MERGE (u)-[:FOLLOWS]->(u2);

MATCH (u2:User {id: 2}), (u2:User {id: 3})
MERGE (u2)-[:FOLLOWS]->(u2);


//relationships - CREATED
MATCH (p:Post {id: 101}), (u:User {id: 3})
MERGE (u)-[:CREATED]->(p);

MATCH (p:Post {id: 102}), (u:User {id: 2})
MERGE (u)-[:CREATED]->(p);

MATCH (p:Post {id: 103}), (u:User {id: 4})
MERGE (u)-[:CREATED]->(p);

//LIKS and COMMENTS
MATCH (u:User {id: 1}), (p:Post {id: 102})
MERGE (u)-[:LIKES]->(p);

MATCH (u:User {id: 4}), (p:Post {id: 102})
MERGE (u)-[:LIKES]->(p);

MATCH (u:User {id: 2}), (p:Post {id: 101})
MERGE (u)-[:LIKES]->(p);

MATCH (u:User {id: 4}), (p:Post {id: 102})
MERGE (u)-[:COMMENTS {text: "i love it"} ]->(p);


//recomendação de amigos em comum
MATCH (me:User {id: 1})-[:FOLLOWS]->(friends)-[:FOLLOWS]->(recommended)
WHERE NOT (me)-[:FOLLOWS]->(recommended)
  AND me <> recommended
RETURN recommended.name AS person,
       COUNT(*) AS amigos_em_comum
ORDER BY amigos_em_comum DESC
LIMIT 5;

//postagem com mais curtida entre meus amigos
MATCH (me:User {id: 1})-[:FOLLOWS]->(friend)-[:CREATED]->(post:Post)
OPTIONAL MATCH (post)<-[:LIKES]-()
RETURN post.title AS postagem,
       COUNT(*) AS curtidas
ORDER BY curtidas DESC
LIMIT 1;

