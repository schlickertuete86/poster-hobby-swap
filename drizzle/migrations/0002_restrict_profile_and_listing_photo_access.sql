DROP POLICY "Profiles are publicly readable" ON public.profiles;

CREATE POLICY "Users can read their own profile"
ON public.profiles
FOR SELECT
TO authenticated
USING ((select auth.uid()) = id);

DROP POLICY "Public can view listing photos" ON storage.objects;

CREATE POLICY "Users can view their listing photos"
ON storage.objects
FOR SELECT
TO authenticated
USING (
  bucket_id = 'listing-photos'
  AND (storage.foldername(name))[1] = (select auth.uid())::text
);