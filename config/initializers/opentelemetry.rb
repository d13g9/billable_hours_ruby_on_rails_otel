require 'opentelemetry/sdk'
require 'opentelemetry/exporter/otlp'
require 'opentelemetry/instrumentation/all'

# Point this to your local Docker OpenTelemetry Collector endpoint
# Standard OTLP HTTP receiver port is 4318
COLLECTOR_URL = ENV.fetch('OTEL_COLLECTOR_URL', 'http://localhost:4318')

OpenTelemetry::SDK.configure do |c|
  # Identifies this service in your Dynatrace console
  c.service_name    = 'rails-app' 
  c.service_version = '1.0.0'

 c.resource = OpenTelemetry::SDK::Resources::Resource.create(
    'deployment.environment' => 'production',
    'team' => 'backend'
  )

  # Enable automatic instrumentation hooks for Rails, ActiveRecord, etc.
  c.use_all

  # Send traces directly to your local Docker collector
  c.add_span_processor(
    OpenTelemetry::SDK::Trace::Export::BatchSpanProcessor.new(
      OpenTelemetry::Exporter::OTLP::Exporter.new(
        endpoint: "http://localhost:4318/v1/traces"
      )
    )
  )
end