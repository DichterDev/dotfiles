local schema = {
	_sections = {
		{ label = "[Unit]", detail = "Generic unit metadata & dependencies" },
		{ label = "[Container]", detail = "Podman container specification" },
		{ label = "[Network]", detail = "Podman network specification" },
		{ label = "[Volume]", detail = "Podman volume specification" },
		{ label = "[Pod]", detail = "Podman pod specification" },
		{ label = "[Kube]", detail = "Kubernetes YAML playback specification" },
		{ label = "[Build]", detail = "Container image build specification" },
		{ label = "[Image]", detail = "Container image pull specification" },
		{ label = "[Service]", detail = "Systemd service lifecycle options" },
		{ label = "[Install]", detail = "Systemd unit installation & target options" },
	},
	Unit = {
		{ label = "Description=", detail = "Human-readable unit description" },
		{ label = "After=", detail = "Start after listed units (e.g. network-online.target)" },
		{ label = "Before=", detail = "Start before listed units" },
		{ label = "Requires=", detail = "Hard dependency on other units" },
		{ label = "Wants=", detail = "Weak dependency on other units" },
	},
	Container = {
		{ label = "Image=", detail = "Container image to run (e.g. docker.io/library/nginx:latest)" },
		{ label = "ContainerName=", detail = "Custom name for the container" },
		{ label = "Network=", detail = "Connect to a Quadlet .network or Podman network" },
		{ label = "PublishPort=", detail = "Expose port (host:container)" },
		{ label = "Volume=", detail = "Mount volume or host path (source:dest[:options])" },
		{ label = "Environment=", detail = "Set environment variable (KEY=VALUE)" },
		{ label = "EnvironmentFile=", detail = "Load environment variables from file" },
		{ label = "Label=", detail = "Set OCI/Traefik container label (KEY=VALUE)" },
		{ label = "Exec=", detail = "Override container command" },
		{ label = "Pod=", detail = "Run container inside a Quadlet .pod" },
		{ label = "Secret=", detail = "Mount Podman secret" },
		{ label = "AutoUpdate=", detail = "Auto-update policy (registry | local)" },
		{ label = "AddCapability=", detail = "Add Linux capability" },
		{ label = "DropCapability=", detail = "Drop Linux capability" },
		{ label = "User=", detail = "UID or username inside container" },
		{ label = "Timezone=", detail = "Container timezone" },
		{ label = "HealthCmd=", detail = "Healthcheck command" },
	},
	Network = {
		{ label = "NetworkName=", detail = "Custom Podman network name" },
		{ label = "Subnet=", detail = "Network CIDR subnet" },
		{ label = "Gateway=", detail = "Gateway IP address" },
		{ label = "Driver=", detail = "Network driver (bridge, macvlan, ipvlan)" },
		{ label = "Internal=", detail = "Restrict external access (true/false)" },
		{ label = "Label=", detail = "Network metadata label" },
	},
	Volume = {
		{ label = "VolumeName=", detail = "Custom Podman volume name" },
		{ label = "Driver=", detail = "Volume driver" },
		{ label = "Device=", detail = "Device or path to mount" },
		{ label = "Options=", detail = "Mount options" },
		{ label = "Label=", detail = "Volume metadata label" },
	},
	Service = {
		{ label = "Restart=", detail = "Restart policy (always, on-failure, no)" },
		{ label = "RestartSec=", detail = "Time to sleep before restarting" },
		{ label = "TimeoutStartSec=", detail = "Startup timeout" },
	},
	Install = {
		{ label = "WantedBy=", detail = "Target unit (e.g. default.target, multi-user.target)" },
		{ label = "RequiredBy=", detail = "Hard target dependency" },
	},
}

local function get_current_section(bufnr, row)
	for i = row, 0, -1 do
		local line = vim.api.nvim_buf_get_lines(bufnr, i, i + 1, false)[1]
		if line then
			local section = line:match("^%s*%[([%w_]+)%]")
			if section then
				return section
			end
		end
	end
	return nil
end

local function create_server()
	local closing = false
	return {
		request = function(method, params, callback)
			if method == "initialize" then
				callback(nil, {
					capabilities = {
						completionProvider = {
							triggerCharacters = { "[" },
						},
					},
				})
			elseif method == "textDocument/completion" then
				local bufnr = vim.uri_to_bufnr(params.textDocument.uri)
				local row = params.position.line
				local line = vim.api.nvim_buf_get_lines(bufnr, row, row + 1, false)[1] or ""

				local entries = {}
				if line:match("^%s*%[") then
					entries = schema._sections
				else
					local section = get_current_section(bufnr, row)
					entries = (section and schema[section]) or schema._sections
				end

				local items = vim.tbl_map(function(item)
					return {
						label = item.label,
						kind = 10, -- LSP CompletionItemKind.Property
						detail = item.detail,
					}
				end, entries)

				callback(nil, { isIncomplete = false, items = items })
			elseif method == "shutdown" then
				callback(nil, nil)
			end
			return true, 1
		end,
		notify = function(method)
			if method == "exit" then
				closing = true
			end
		end,
		is_closing = function()
			return closing
		end,
		terminate = function()
			closing = true
		end,
	}
end

---@type vim.lsp.Config
return {
	name = "quadlet-lsp",
	cmd = create_server,
	root_dir = function(bufnr, on_dir)
		on_dir(vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
	end,
	filetypes = { "quadlet" },
}
