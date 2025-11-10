# 📊 Esercitazione SQL – Subquery nel SELECT

## 🧩 Descrizione

Questa esercitazione mostra come utilizzare una **subquery** all’interno della clausola `SELECT` per calcolare informazioni aggiuntive su un insieme di dati.  
In questo caso, la query restituisce i prodotti con i loro prezzi e il **numero totale di ordini** presenti nella tabella `orders`.

---

## 🧱 Struttura della query

```sql

SELECT
    productid,
    product,
    price,
    (SELECT COUNT(orderid)
     FROM orders) AS totorder
FROM
    products;
```

🧠 Cosa fa la query
-Campo Descrizione
-productid Identificativo univoco del prodotto
-product Nome del prodotto
-price Prezzo del prodotto
-totorder Numero totale di ordini nella tabella orders

🔎 La subquery (SELECT COUNT(orderid) FROM orders) viene eseguita una volta per ogni riga della tabella products, ma restituisce sempre lo stesso valore (il totale degli ordini).

📘 Concetti chiave

Subquery nel SELECT: consente di includere un valore calcolato da un’altra tabella o query.

Funzioni di aggregazione: COUNT() viene usata per contare il numero di righe (in questo caso, ordini).

Cross reference: la subquery non dipende direttamente dalla riga corrente di products, quindi è detta non correlata.
