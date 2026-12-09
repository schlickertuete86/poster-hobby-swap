DROP POLICY "Listings are publicly readable" ON public.listings;

CREATE POLICY "Users can read their own listings"
ON public.listings
FOR SELECT
TO authenticated
USING ((select auth.uid()) = user_id);