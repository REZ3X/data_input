# 🔐 Setup Storage Policies - UI Method (Recommended)

## Method 1: Using Supabase Dashboard UI (EASIER - Use This!)

Since the SQL Editor might give permission errors, use the Dashboard UI instead:

### Step-by-Step Guide:

#### 1. Go to Storage Policies Tab

1. Open Supabase Dashboard
2. Click **Storage** in the sidebar
3. Click on **`profiles`** bucket
4. Click **Policies** tab (next to Configuration)

---

#### 2. Create INSERT Policy (Upload Files)

1. Click **"New policy"** button
2. Select **"For full customization"** or **"Create policy"**
3. Fill in the form:
   - **Policy name**: `Allow public uploads to profiles bucket`
   - **Allowed operation**: ✅ Check **INSERT**
   - **Target roles**: Select **`public`**
   - **USING expression**: Leave empty
   - **WITH CHECK expression**: Enter: `bucket_id = 'profiles'`
4. Click **"Save"** or **"Create policy"**

---

#### 3. Create SELECT Policy (View/Download Files)

1. Click **"New policy"** button again
2. Fill in:
   - **Policy name**: `Allow public reads from profiles bucket`
   - **Allowed operation**: ✅ Check **SELECT**
   - **Target roles**: Select **`public`**
   - **USING expression**: Enter: `bucket_id = 'profiles'`
   - **WITH CHECK expression**: Leave empty
3. Click **"Save"**

---

#### 4. Create UPDATE Policy (Modify Files)

1. Click **"New policy"** button again
2. Fill in:
   - **Policy name**: `Allow public updates to profiles bucket`
   - **Allowed operation**: ✅ Check **UPDATE**
   - **Target roles**: Select **`public`**
   - **USING expression**: Enter: `bucket_id = 'profiles'`
   - **WITH CHECK expression**: Enter: `bucket_id = 'profiles'`
3. Click **"Save"**

---

#### 5. Create DELETE Policy (Remove Files)

1. Click **"New policy"** button again
2. Fill in:
   - **Policy name**: `Allow public deletes from profiles bucket`
   - **Allowed operation**: ✅ Check **DELETE**
   - **Target roles**: Select **`public`**
   - **USING expression**: Enter: `bucket_id = 'profiles'`
   - **WITH CHECK expression**: Leave empty
3. Click **"Save"**

---

## Method 2: Quick Template (If Available)

Some Supabase versions have templates:

1. Click **"New policy"**
2. Look for **"Get started quickly"** or **Templates**
3. Select **"Allow public access"** template
4. Modify it to match the bucket name: `profiles`
5. Apply for all operations: INSERT, SELECT, UPDATE, DELETE

---

## Verification

After creating policies, you should see:

```
Storage → profiles → Policies

✅ Allow public uploads to profiles bucket (INSERT)
✅ Allow public reads from profiles bucket (SELECT)
✅ Allow public updates to profiles bucket (UPDATE)
✅ Allow public deletes from profiles bucket (DELETE)
```

All policies should show:

- **Status**: Enabled (green toggle)
- **Target roles**: public
- **Definition**: bucket_id = 'profiles'

---

## Test Upload

1. Go back to your application
2. Fill in the user form
3. Select an image file
4. Click "Add User"
5. ✅ Should upload successfully without errors!

---

## Troubleshooting

### "Still getting 500 error"

- Make sure all 4 policies are created and **enabled**
- Check that policy names don't have typos
- Verify bucket name is exactly `profiles` (no extra spaces)
- Restart your dev server: `Ctrl+C` then `npm run dev`

### "Can't find Policies tab"

- Make sure you clicked on the bucket name first
- Look for tabs: Configuration | Policies | Explorer
- Try refreshing the Supabase Dashboard page

### "Policy creation fails"

- Make sure you're logged in as the project owner
- Check if bucket `profiles` exists and is public
- Try creating a simpler policy first (just INSERT)

---

## Screenshot Guide

Your Policies tab should look like:

```
┌─────────────────────────────────────────────────────────┐
│ Policies for profiles bucket                            │
├─────────────────────────────────────────────────────────┤
│                                                          │
│ ✅ Allow public uploads to profiles bucket   [Toggle]   │
│    INSERT | public | bucket_id = 'profiles'             │
│                                                          │
│ ✅ Allow public reads from profiles bucket   [Toggle]   │
│    SELECT | public | bucket_id = 'profiles'             │
│                                                          │
│ ✅ Allow public updates to profiles bucket  [Toggle]    │
│    UPDATE | public | bucket_id = 'profiles'             │
│                                                          │
│ ✅ Allow public deletes from profiles bucket [Toggle]   │
│    DELETE | public | bucket_id = 'profiles'             │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

---

**Good luck! 🚀**
