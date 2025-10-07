-- ============================================
-- SUPABASE STORAGE POLICIES
-- Fix "new row violates row-level security policy" Error
-- ============================================

-- IMPORTANT: Run this in Supabase SQL Editor
-- Dashboard → SQL Editor → New Query

-- Note: RLS is already enabled by default in Supabase
-- You don't need to enable it manually

-- ============================================
-- CREATE POLICIES FOR 'profiles' BUCKET
-- ============================================

-- Policy 1: Allow anyone to UPLOAD files to profiles bucket
CREATE POLICY "Allow public uploads to profiles bucket"
ON storage.objects
FOR INSERT
TO public
WITH CHECK (bucket_id = 'profiles');

-- Policy 2: Allow anyone to READ/VIEW files from profiles bucket
CREATE POLICY "Allow public reads from profiles bucket"
ON storage.objects
FOR SELECT
TO public
USING (bucket_id = 'profiles');

-- Policy 3: Allow anyone to UPDATE files in profiles bucket
CREATE POLICY "Allow public updates to profiles bucket"
ON storage.objects
FOR UPDATE
TO public
USING (bucket_id = 'profiles')
WITH CHECK (bucket_id = 'profiles');

-- Policy 4: Allow anyone to DELETE files from profiles bucket
CREATE POLICY "Allow public deletes from profiles bucket"
ON storage.objects
FOR DELETE
TO public
USING (bucket_id = 'profiles');

-- ============================================
-- VERIFICATION
-- ============================================
-- After running the above, you should see 4 policies listed in:
-- Storage → profiles bucket → Policies tab

-- To verify policies are created, run:
SELECT 
  schemaname,
  tablename,
  policyname,
  permissive,
  roles,
  cmd
FROM pg_policies 
WHERE tablename = 'objects' 
  AND schemaname = 'storage'
  AND policyname LIKE '%profiles%';

-- ============================================
-- SUCCESS INDICATORS
-- ============================================
-- ✅ You should see 4 policies with names containing "profiles"
-- ✅ Each policy should target different operations: INSERT, SELECT, UPDATE, DELETE
-- ✅ After running this, file uploads should work without errors
