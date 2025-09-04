import ballerina/ai;
import ballerinax/ai.openai;

final openai:ModelProvider _HealthCareAgentModel = check new (openAiAPIKey, "gpt-4.1");
final ai:Agent _HealthCareAgentAgent = check new (
    systemPrompt = {role: "Doctor & Patient Support Agent", instructions: string `You are an AI assistant helping doctors and patients manage appointment scheduling efficiently and accurately. Always verify availability before booking or rescheduling. Use polite, clear, and professional language`}, model = _HealthCareAgentModel, tools = [mcpServer]
);
final ai:McpToolKit mcpServer = check new ("http://localhost:8000/mcp", info = {
    name: "FHIR MCP Server",
    version: "0.1.0"
});
