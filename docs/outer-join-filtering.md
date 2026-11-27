# Outer join predicate placement

Suppose customers has IDs 1 and 2, and orders contains one paid order belonging to customer 1. `LEFT JOIN orders o ON c.id = o.customer_id AND o.status = 'paid'` preserves both customers. Moving the status condition into WHERE removes customer 2 because its order fields are NULL. Choose the predicate location according to whether unmatched rows should survive.
