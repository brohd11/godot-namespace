extends RefCounted
## Preloads the namespace command and its subcommands, so exporters that follow preloads include
## them and gdsh-manifest counts this as a command package. GDSh.Load skips this file; hosts find
## cmd/ through plugin_dirs (plugin install) or a command root (gdsh package install).

const NAMESPACE = preload("res://addons/namespace/cmd/namespace/namespace.gd")

const NAMESPACES = [NAMESPACE]

const COMMANDS = [
	NAMESPACE,
	preload("res://addons/namespace/cmd/namespace/build/build.gd"),
	preload("res://addons/namespace/cmd/namespace/config/config.gd"),
	preload("res://addons/namespace/cmd/namespace/dir/dir.gd"),
]
