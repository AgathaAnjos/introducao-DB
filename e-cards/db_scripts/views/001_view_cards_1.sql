-- Criar a view que junta todas as tabelas
CREATE OR REPLACE VIEW vw_cards_full AS
SELECT 
    c.id,
    c.hp,
    c.name,
    c.info,
    c.attack,
    c.damage,
    c.weak,
    c.resis,
    c.retreat,
    c.cardNumberInCollection,
    col.collectionSetName,
    col.releaseData,
    col.totalCardsInCollection,
    t.typeName,
    s.stageName
FROM tbl_cards c
JOIN tbl_collections col ON c.collection_id = col.id
JOIN tbl_types t ON c.type_id = t.id
JOIN tbl_stages s ON c.stage_id = s.id;
