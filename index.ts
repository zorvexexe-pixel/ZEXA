// Optional scheduled maintenance endpoint. Keep JWT verification enabled;
// invoke only from a trusted scheduler using a server-side secret if enabled.
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
Deno.serve(async req=>{
 if(req.method!=="POST")return new Response("POST only",{status:405});
 const secret=Deno.env.get("MAINTENANCE_SECRET");if(!secret||req.headers.get("x-maintenance-secret")!==secret)return new Response("Unauthorized",{status:401});
 const sb=createClient(Deno.env.get("SUPABASE_URL")!,Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
 const cutoff=new Date(Date.now()-90*86400000).toISOString();
 const {error}=await sb.from("agent_activity").delete().lt("created_at",cutoff);
 if(error)return Response.json({error:error.message},{status:500});
 return Response.json({ok:true});
});