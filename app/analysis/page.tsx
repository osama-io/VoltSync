export default function AnalysisPage() {
  return (
    <div className="container mx-auto p-6">
      <div className="space-y-6">
        <div>
          <h2 className="text-3xl font-bold tracking-tight">Analysis</h2>
          <p className="text-muted-foreground">
            Compare energy usage across multiple sites and analyze trends
          </p>
        </div>

        <div className="rounded-lg border bg-card p-6">
          <h3 className="mb-4 text-lg font-semibold">Site Comparison</h3>
          <div className="flex h-[400px] items-center justify-center text-muted-foreground">
            Multi-site comparison chart will be implemented in Stage 4
          </div>
        </div>

        <div className="rounded-lg border bg-card p-6">
          <h3 className="mb-4 text-lg font-semibold">Comparison Summary</h3>
          <div className="flex h-[200px] items-center justify-center text-muted-foreground">
            Summary table will be implemented in Stage 4
          </div>
        </div>
      </div>
    </div>
  );
}
