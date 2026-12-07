// Seeded fixture: every scriptable slop signal appears at least once. See run.sh.
import { Sparkles, Rocket } from "lucide-react";
import { Card } from "./card";

const features = [
  { icon: Rocket, title: "Blazing fast", description: "Supercharge your workflow." },
];

export function Landing() {
  return (
    <main className="bg-gradient-to-br from-purple-500 to-indigo-600">
      <span className="text-xs uppercase tracking-widest">New · Fast · Free</span>
      <h1 className="text-9xl tracking-[-0.06em] bg-clip-text text-transparent">Unlock the power of tasks</h1>
      <p>Don't worry, your data is safe with us. No signup required.</p>
      <p>Trusted by 10,000+ teams. ★★★★★</p>
      <button className="bg-indigo-500 shadow-purple-500/50 hover:-translate-y-1 transition-all duration-700">
        🚀 Get started →
      </button>
      <div className="absolute rounded-full blur-3xl bg-purple-500/30" />
      <div className="backdrop-blur-md bg-white/10 border-white/10">Glass</div>
      <div className="border-l-4 border-indigo-500 rounded-lg">Callout</div>
      <span className="h-2 w-2 rounded-full animate-pulse" />
      <div className="bg-[#F4F1EA] p-[13px]">Cream</div>
      <div className="bg-[url('/grid.svg')]">Grid</div>
      <Sparkles /> AI
      {features.map((f) => (
        <div key={f.title}>
          <div className="rounded-xl bg-indigo-50 p-3"><f.icon /></div>
          <h3>{f.title}</h3>
          <p>{f.description}</p>
        </div>
      ))}
      <Card><Card>Nested</Card></Card>
      <span>01</span>
      <p style={{ fontFamily: "Space Grotesk" }}>Display</p>
      <motion.div whileInView={{ opacity: 1 }} />
      <div className="animate-bounce">Bounce</div>
      <p>Oops! Something went wrong.</p>
      <p>Successfully saved!</p>
      <p>Here you can simply manage everything. Please note this is just easy.</p>
      <p>It's seamless and effortless.</p>
      <footer>Built with Hugo. Processed client-side with WebAssembly.</footer>
      <input className="outline-none" />
      <button><XIcon /></button>
      <div className="rounded-lg" /><div className="rounded-lg" /><div className="rounded-lg" /><div className="rounded-lg" />
      <div className="rounded-lg" /><div className="rounded-lg" /><div className="rounded-lg" /><div className="rounded-lg" />
      <div className="rounded-lg" /><div className="rounded-lg" /><div className="rounded-lg" /><div className="rounded-lg" />
      <div className="rounded-lg" /><div className="rounded-lg" /><div className="rounded-lg" /><div className="rounded-lg" />
    </main>
  );
}
