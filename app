page.js 
"use client";

import { useEffect, useState } from "react"; import { motion } from "framer-motion";

export default function Page() { const [loading, setLoading] = useState(true); const [screen, setScreen] = useState("splash"); // splash | login | home

useEffect(() => { const t = setTimeout(() => { setLoading(false); setScreen("login"); }, 2200); return () => clearTimeout(t); }, []);

if (loading || screen === "splash") { return ( <div className="h-screen w-full flex items-center justify-center bg-black overflow-hidden"> <motion.div initial={{ opacity: 0, scale: 0.8 }} animate={{ opacity: 1, scale: 1 }} transition={{ duration: 1 }} className="text-center" > <h1 className="text-5xl md:text-7xl font-bold tracking-widest text-transparent bg-clip-text bg-gradient-to-r from-cyan-400 via-white to-blue-500 drop-shadow-[0_0_25px_rgba(0,255,255,0.7)]"> PRAJVERSE </h1> <p className="text-cyan-300 mt-4 tracking-widest"> a brainnexusai Technology </p> </motion.div> </div> ); }

return ( <div className="h-screen w-full bg-black text-white relative overflow-hidden"> {/* Neon background glow */} <div className="absolute inset-0 bg-[radial-gradient(circle_at_top,rgba(0,255,255,0.2),transparent_40%),radial-gradient(circle_at_bottom,rgba(0,100,255,0.2),transparent_40%)]" />

{/* Header */}
  <div className="relative z-10 text-center pt-10">
    <h1 className="text-4xl md:text-6xl font-extrabold tracking-widest text-transparent bg-clip-text bg-gradient-to-r from-white via-cyan-300 to-blue-500 drop-shadow-[0_0_20px_rgba(0,255,255,0.6)]">
      PRAJVERSE
    </h1>
    <p className="text-cyan-300 mt-2 text-lg">Ai Growth Engine</p>
  </div>

  {/* Login Card */}
  <div className="relative z-10 flex items-center justify-center mt-20">
    <div className="w-[90%] max-w-md p-6 rounded-2xl border border-cyan-400/30 bg-white/5 backdrop-blur-xl shadow-[0_0_40px_rgba(0,255,255,0.15)]">
      <h2 className="text-xl font-semibold text-center mb-6 text-cyan-200">
        Enter Prajverse
      </h2>

      <button
        className="w-full py-3 mb-4 rounded-xl bg-gradient-to-r from-cyan-500 to-blue-600 hover:scale-105 transition text-black font-semibold shadow-[0_0_20px_rgba(0,255,255,0.5)]"
        onClick={() => alert("Google Auth Placeholder (use NextAuth)")}
      >
        Continue with Google
      </button>

      <input
        type="email"
        placeholder="Email login (optional)"
        className="w-full p-3 rounded-xl bg-black/40 border border-cyan-500/30 mb-4 outline-none focus:border-cyan-300"
      />

      <button
        className="w-full py-3 rounded-xl border border-cyan-400 text-cyan-200 hover:bg-cyan-500/10 transition"
        onClick={() => setScreen("home")}
      >
        Login / Enter
      </button>

      <p className="text-xs text-center text-gray-400 mt-4">
        Secure AI access powered by BrainNexusAI
      </p>
    </div>
  </div>

  {/* Home Screen */}
  {screen === "home" && (
    <div className="absolute inset-0 flex items-center justify-center z-20 bg-black/80 backdrop-blur-md">
      <div className="text-center">
        <h1 className="text-3xl text-cyan-300">Welcome to PRAJVERSE</h1>
        <p className="text-gray-400 mt-2">
          Your AI Growth Engine is now active.
        </p>
      </div>
    </div>
  )}
</div>

); }
npx create-next-app@latest prajverse
npm install framer-motion
app/page.js  (ya page.jsx)
