import { createClient } from '@supabase/supabase-js';
import type { SupabaseClient } from '@supabase/supabase-js';
export type Category={id?:string;name:string;slug:string;description?:string};
export type Article={id:string;title:string;slug:string;category:string;categories?:string[];excerpt:string|null;cover_image:string|null;content:string;apply_label:string|null;apply_url:string|null;status:'draft'|'published';created_at:string;updated_at:string};
const url=process.env.NEXT_PUBLIC_SUPABASE_URL,key=process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;let supabase:SupabaseClient|null=null;
export function getSupabase():SupabaseClient{if(!url||!key)throw new Error('Supabase is not configured. Add NEXT_PUBLIC_SUPABASE_URL and NEXT_PUBLIC_SUPABASE_ANON_KEY.');if(!supabase)supabase=createClient(url,key,{auth:{persistSession:true,autoRefreshToken:true,detectSessionInUrl:true}});return supabase;}
