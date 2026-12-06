local collections = {
  ["ansible.builtin"] = {
    "add_host", "apt", "apt_key", "apt_repository", "assemble", "assert",
    "async_status", "blockinfile", "command", "copy", "cron", "debconf",
    "debug", "dnf", "dpkg_selections", "expect", "fail", "fetch", "file",
    "find", "gather_facts", "getent", "get_url", "git", "group", "group_by",
    "hostname", "import_playbook", "import_role", "import_tasks", "include",
    "include_role", "include_tasks", "include_vars", "iptables", "known_hosts",
    "lineinfile", "meta", "package", "package_facts", "pause", "ping", "pip",
    "raw", "reboot", "replace", "rpm_key", "script", "service",
    "service_facts", "set_fact", "set_stats", "setup", "shell", "slurp",
    "stat", "subversion", "systemd", "systemd_service", "sysvinit", "tempfile",
    "template", "unarchive", "uri", "user", "validate_argument_spec",
    "wait_for", "wait_for_connection", "yum", "yum_repository",
  },
  ["ansible.posix"] = {
    "acl", "at", "authorized_key", "firewalld", "firewalld_info", "mount",
    "patch", "seboolean", "selinux", "synchronize", "sysctl",
  },
  ["ansible.utils"] = { "cli_parse", "fact_diff", "update_fact" },
  ["community.crypto"] = {
    "acme_account", "acme_account_info", "acme_certificate",
    "acme_certificate_revoke", "acme_challenge_cert_helper", "acme_inspect",
    "certificate_complete_chain", "crypto_info", "ecs_certificate", "ecs_domain",
    "get_certificate", "luks_device", "openssh_cert", "openssh_keypair",
    "openssl_csr", "openssl_csr_info", "openssl_csr_pipe", "openssl_dhparam",
    "openssl_pkcs12", "openssl_privatekey", "openssl_privatekey_convert",
    "openssl_privatekey_info", "openssl_privatekey_pipe", "openssl_publickey",
    "openssl_publickey_info", "openssl_signature", "openssl_signature_info",
    "x509_certificate", "x509_certificate_info", "x509_certificate_pipe",
    "x509_crl", "x509_crl_info",
  },
  ["community.libvirt"] = { "virt", "virt_net", "virt_pool" },
}

local function expand_fqcn()
  for collection, modules in pairs(collections) do
    for _, module in ipairs(modules) do
      vim.cmd(string.format(
        "%%s/^\\(\\s\\+\\)%s:/\\1%s.%s:/gce",
        module,
        collection,
        module
      ))
    end
  end
end

vim.api.nvim_create_user_command("ExpandFQCN", expand_fqcn, {})
