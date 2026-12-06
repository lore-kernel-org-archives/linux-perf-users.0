Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583713;
	b=iM+jwkmCBfA+tac2N/50SAbsiEgADnpeZKwvnNs3sXjvDLXV0WHbgcCsj018lP3EIsPq
	 A0+tLg5d+AM8m/bXUpkOcQKDUGEnBbxHaTdxyvqg5ehRia9c2LKkQZ5ERLJFOSCqBQcti
	 1NucFt5SBT+46LmfyjhVQxKh93Okk4kv1pTVK7kpc4+o+496u3m8PO7SqVur7liE81JA6
	 3lvVB0o8fRLVbYUBpnkaz+xZOpvAjEcRrwMZIkCWN4dRJRC856UhRQ1TTYrwqeE/dywob
	 DL+xVuFA9SDxU/7rti6I15tiSRXas+zB5sZaUQfc6AjXUeUmFlJyHclPCfWx1K7tvFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cVRRk7hjj9OFpuzUfO8aPBTpkBUTbhoXytejRR8Usvc=;
	b=TX9wBpQYRTVkfW5KM9FMytR5ra7X3FY0UCq/GdjbgYXeSvcUgb59VhcQ1xxB8ktp0I/k
	 4GtMgMvQ9658G0WN+ZrNRNyfDvgRtVwRXQJtO8+gDqyt0SRX0KN4diGARLYfm/aeC0130
	 QCeCM856bDnAaDg7vhbl9M9zaOjVW2ewZ88T2QFSf9US71Dn4kUfTAbFkmoaDGpZnNvB9
	 uLwzBx2hdSUI4HC6wopG5MwCMJT5lBg+OWggklPz7K+e+c70FT5bMGgmVL6ZJPoHV/Y+d
	 cI/eosBy+UbnRaSeGmskeRuBxu9VMNzKfryVAV6+M9cYOTOFGm/ZYSmnGh7IzRMeaEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ecLklnMR;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F8C606A33F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F8C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ecLklnMR
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so2388233c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583712; x=1797188512; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVRRk7hjj9OFpuzUfO8aPBTpkBUTbhoXytejRR8Usvc=;
        b=ecLklnMRjbMj6TFHV7yDGV+GxHixgnU30ocotLXdJItPHBulJiw0NvpO7AE9xlNGq+
         LAcSDZsivEI05vtfZ7cyzLEEIx6Ls6pKQsytFz6CIIDJxs16+fEGiQJfzZ7VTV2XZw8R
         dMldqzS/xvcf9ygxn5DnOCvpLUwbYFXSKLnjf5Psvu9wD6dt4rXxvdofO95+8mILwu5a
         aIzXMF7hIkULCTyqivko28zkzVQWHsp14l23nGLnMNeEmSD+Lw4RVBdqRYt/72dJQ8kQ
         ZyQuzJwYpjRh8DAWJNDWfd9Tpvz+F5W+IHBb6DQe0CG6VCJWoF0D7osAssdv/ldmVLZQ
         Y02g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583712; x=1797188512;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cVRRk7hjj9OFpuzUfO8aPBTpkBUTbhoXytejRR8Usvc=;
        b=1Uaigh/3WNHOUGMoEjmgqSeSBNFV1BrljYw/DhYwzI9veIfj0hC7+F8zNHoABcsxxf
         nYVcXatgebuypnP8fr5YZ1dMNTLcI1jB9HGViQa4mKClSLw7/P/4pL2nbAB9s8EUZxxW
         qJxkwWYlFzdCoQc+Ms55hqkZoDCaslTqL2fq4VvOczJNCID8YoOomamFlv+UyhuY4QN+
         1CWVGwEURwfNTWgcWYpgZCbr0S4AWXTlXCKBG02fJzDz92pZpmiBgD79L3IGg7OP7Q6/
         OQfQU46FznHcUk1CIt5U1lmSyh1deQTIS+VixQaTmfOTPvVzqbnMTdBepdeIH5Mm3fvd
         fzZA==
X-Forwarded-Encrypted: i=1; AL+hErGXfx3sUtDGMgM6/yEYBTH4FzjQ8P4H1SZBm1jT38yVJz+zBai0kWddPB+7rWk99jadg+yVdxUeBL+niosUWPGj@vger.kernel.org
X-Gm-Message-State: APuU4Z8oLVfs3Gxvn9ZXf087bfv7/l1h6qz6iImf6TaX9kIpj3wVhnbq
	iUnMlsPGyunQx48K0smA5h5OUTGMrFfe8MlDRWht6Z3UC0jhLXS8CNugkoeJAjuq7jwiGF9U3rb
	bkrppORkltw==
X-Received: from dlec19-n2.prod.google.com ([2002:a05:701b:4293:20b0:184:b43a:63ac])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2812:b0:1b2:4c54:d976
 with SMTP id a92af1059eb24-1b5d7253e1fmr6685633c88.31.1796583711295; Sun, 06
 Dec 2026 11:01:51 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:53 -0800
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-13-irogers@google.com>
Subject: [PATCH v12 12/12] perf symbol: Enable lazy symbol loading by default
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Default symbol_conf.lazy_load_symbols to true so perf avoids eagerly
reading and demangling every userspace ELF symbol name when samples only
reference a fraction of a binary's symbols. Users can restore eager
loading with --no-lazy-load-symbols.

Update:
- tools/perf/util/symbol.c: initialize .lazy_load_symbols = true.
- tools/perf/builtin-{report,script,top}.c and Documentation: document
  default-on behavior and --no-lazy-load-symbols.
- tools/perf/bench/symbols.c: expose --[no-]lazy-load-symbols so the
  symbols benchmark can measure both lazy (default) and eager loading.
- tools/perf/tests/shell/lazy_load_symbols.sh: pass
  --no-lazy-load-symbols for the eager baseline (and verify it emits no
  lazy-name debug lines) and compare against default invocation.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-report.txt    | 13 +++++----
 tools/perf/Documentation/perf-script.txt    | 13 +++++----
 tools/perf/Documentation/perf-top.txt       | 14 +++++-----
 tools/perf/bench/symbols.c                  |  9 +++++-
 tools/perf/builtin-report.c                 |  2 +-
 tools/perf/builtin-script.c                 |  2 +-
 tools/perf/builtin-top.c                    |  2 +-
 tools/perf/tests/shell/lazy_load_symbols.sh | 31 +++++++++++++--------
 tools/perf/util/symbol.c                    |  1 +
 9 files changed, 53 insertions(+), 34 deletions(-)

diff --git a/tools/perf/Documentation/perf-report.txt b/tools/perf/Documentation/perf-report.txt
index b8c34bb4cd74..58722761b4de 100644
--- a/tools/perf/Documentation/perf-report.txt
+++ b/tools/perf/Documentation/perf-report.txt
@@ -349,12 +349,13 @@ OPTIONS
 
 --lazy-load-symbols::
 	Read and demangle userspace ELF symbol names only when perf needs
-	them. By default, perf reads every symbol name from each binary
-	referenced by a sample. This option reduces memory use when samples
-	reference only a small fraction of a large binary's symbols. The
-	names are read from the binaries while perf report runs, so the
-	binaries must not change in the meantime. If a binary cannot be
-	opened when a name is needed, perf shows that symbol as unknown.
+	them. Enabled by default, disable with --no-lazy-load-symbols to read
+	every symbol name eagerly from each binary referenced by a sample.
+	Lazy loading reduces memory use when samples reference only a small
+	fraction of a large binary's symbols. The names are read from the
+	binaries while perf report runs, so the binaries must not change in
+	the meantime. If a binary cannot be opened when a name is needed,
+	perf shows that symbol as unknown.
 
 -G::
 --inverted::
diff --git a/tools/perf/Documentation/perf-script.txt b/tools/perf/Documentation/perf-script.txt
index 844167017521..5c70ba94f20c 100644
--- a/tools/perf/Documentation/perf-script.txt
+++ b/tools/perf/Documentation/perf-script.txt
@@ -345,12 +345,13 @@ include::itrace.txt[]
 
 --lazy-load-symbols::
 	Read and demangle userspace ELF symbol names only when perf needs
-	them. By default, perf reads every symbol name from each binary
-	referenced by a sample. This option reduces memory use when samples
-	reference only a small fraction of a large binary's symbols. The
-	names are read from the binaries while perf script runs, so the
-	binaries must not change in the meantime. If a binary cannot be
-	opened when a name is needed, perf shows that symbol as unknown.
+	them. Enabled by default, disable with --no-lazy-load-symbols to read
+	every symbol name eagerly from each binary referenced by a sample.
+	Lazy loading reduces memory use when samples reference only a small
+	fraction of a large binary's symbols. The names are read from the
+	binaries while perf script runs, so the binaries must not change in
+	the meantime. If a binary cannot be opened when a name is needed,
+	perf shows that symbol as unknown.
 
 --ns::
 	Use 9 decimal places when displaying time (i.e. show the nanoseconds)
diff --git a/tools/perf/Documentation/perf-top.txt b/tools/perf/Documentation/perf-top.txt
index 9ec039c8e0b9..3e7580d23350 100644
--- a/tools/perf/Documentation/perf-top.txt
+++ b/tools/perf/Documentation/perf-top.txt
@@ -220,13 +220,13 @@ Default is to monitor all CPUS.
 
 --lazy-load-symbols::
 	Read and demangle userspace ELF symbol names only when perf needs
-	them. By default, perf reads every symbol name from each binary
-	referenced by a sample. This option reduces memory use when samples
-	reference only a small fraction of a large binary's symbols. The
-	names are read from the binaries while perf top runs, so a binary
-	that is updated in the meantime can show wrong names. If a binary
-	cannot be opened when a name is needed, perf shows that symbol as
-	unknown.
+	them. Enabled by default, disable with --no-lazy-load-symbols to read
+	every symbol name eagerly from each binary referenced by a sample.
+	Lazy loading reduces memory use when samples reference only a small
+	fraction of a large binary's symbols. The names are read from the
+	binaries while perf top runs, so a binary that is updated in the
+	meantime can show wrong names. If a binary cannot be opened when a
+	name is needed, perf shows that symbol as unknown.
 
 --ignore-callees=<regex>::
         Ignore callees of the function(s) matching the given regex.
diff --git a/tools/perf/bench/symbols.c b/tools/perf/bench/symbols.c
index c5043fc08198..93a62c50ac40 100644
--- a/tools/perf/bench/symbols.c
+++ b/tools/perf/bench/symbols.c
@@ -41,6 +41,8 @@ static const struct option options[] = {
 		     "Number of incremental symbol appends per iteration (default: 200)"),
 	OPT_BOOLEAN(0, "no-demangle", &no_demangle,
 		    "Disable symbol demangling during ELF load"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when needed (disable with --no-lazy-load-symbols)"),
 	OPT_END()
 };
 
@@ -238,17 +240,21 @@ int bench_symbols(int argc, const char **argv)
 	char exe_buf[PATH_MAX];
 	const char *path;
 	bool orig_demangle;
+	bool orig_lazy = symbol_conf.lazy_load_symbols;
 	bool skipped = false;
 	int err;
 
 	argc = parse_options(argc, argv, options, bench_usage, 0);
 	if (argc) {
+		symbol_conf.lazy_load_symbols = orig_lazy;
 		usage_with_options(bench_usage, options);
 		exit(EXIT_FAILURE);
 	}
 
-	if (symbol__init(NULL) < 0)
+	if (symbol__init(NULL) < 0) {
+		symbol_conf.lazy_load_symbols = orig_lazy;
 		return -1;
+	}
 
 	orig_demangle = symbol_conf.demangle;
 	if (no_demangle)
@@ -268,6 +274,7 @@ int bench_symbols(int argc, const char **argv)
 		err = do_synthetic_symbols_bench();
 
 	symbol_conf.demangle = orig_demangle;
+	symbol_conf.lazy_load_symbols = orig_lazy;
 	symbol__exit();
 	return err;
 }
diff --git a/tools/perf/builtin-report.c b/tools/perf/builtin-report.c
index 8ca54463a84b..baedc3dec6db 100644
--- a/tools/perf/builtin-report.c
+++ b/tools/perf/builtin-report.c
@@ -1415,7 +1415,7 @@ int cmd_report(int argc, const char **argv)
 		    "anything beyond the specified depth will be ignored. "
 		    "Default: kernel.perf_event_max_stack or " __stringify(PERF_MAX_STACK_DEPTH)),
 	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
-		    "Read symbol names only when they are needed"),
+		    "Read symbol names only when needed (disable with --no-lazy-load-symbols)"),
 	OPT_BOOLEAN('G', "inverted", &report.inverted_callchain,
 		    "alias for inverted call graph"),
 	OPT_CALLBACK(0, "ignore-callees", NULL, "regex",
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132..67aceb651304 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -4288,7 +4288,7 @@ int cmd_script(int argc, const char **argv)
 		     "anything beyond the specified depth will be ignored. "
 		     "Default: kernel.perf_event_max_stack or " __stringify(PERF_MAX_STACK_DEPTH)),
 	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
-		    "Read symbol names only when they are needed"),
+		    "Read symbol names only when needed (disable with --no-lazy-load-symbols)"),
 	OPT_BOOLEAN(0, "reltime", &reltime, "Show time stamps relative to start"),
 	OPT_BOOLEAN(0, "deltatime", &deltatime, "Show time stamps relative to previous event"),
 	OPT_BOOLEAN('I', "show-info", &show_full_info,
diff --git a/tools/perf/builtin-top.c b/tools/perf/builtin-top.c
index 02363e5c6460..636be34ecc87 100644
--- a/tools/perf/builtin-top.c
+++ b/tools/perf/builtin-top.c
@@ -1590,7 +1590,7 @@ int cmd_top(int argc, const char **argv)
 		    "Set the maximum stack depth when parsing the callchain. "
 		    "Default: kernel.perf_event_max_stack or " __stringify(PERF_MAX_STACK_DEPTH)),
 	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
-		    "Read symbol names only when they are needed"),
+		    "Read symbol names only when needed (disable with --no-lazy-load-symbols)"),
 	OPT_CALLBACK(0, "ignore-callees", NULL, "regex",
 		   "ignore callees of these functions in call graphs",
 		   report_parse_ignore_callees_opt),
diff --git a/tools/perf/tests/shell/lazy_load_symbols.sh b/tools/perf/tests/shell/lazy_load_symbols.sh
index 79d04442191d..044ab6ade7f5 100755
--- a/tools/perf/tests/shell/lazy_load_symbols.sh
+++ b/tools/perf/tests/shell/lazy_load_symbols.sh
@@ -3,7 +3,7 @@
 # Lazy symbol loading tests (exclusive)
 #
 # Verifies that perf script and perf report print the same output with
-# --lazy-load-symbols as with the default eager loader.
+# the default lazy loader as with --no-lazy-load-symbols.
 
 set -e
 
@@ -31,6 +31,7 @@ passed=0
 temp_dir=$(mktemp -d /tmp/__perf_test.lazy_load.XXXXX)
 perfdata="${temp_dir}/perf.data"
 eager_out="${temp_dir}/eager.out"
+eager_err="${temp_dir}/eager.err"
 lazy_out="${temp_dir}/lazy.out"
 lazy_err="${temp_dir}/lazy.err"
 ns_pid=
@@ -52,9 +53,16 @@ trap_cleanup() {
 trap trap_cleanup EXIT TERM INT
 
 # check_lazy_names CASE
-# Return whether perf was loaded with lazy names. If not, report CASE as
-# skipped when perf's symbol table cannot have them, and as failed otherwise.
+# Return whether perf was loaded with lazy names by default and eagerly with
+# --no-lazy-load-symbols. If not, report CASE as skipped when perf's symbol
+# table cannot have lazy names, and as failed otherwise.
 check_lazy_names() {
+	if grep -F "${perf_path}: " "${eager_err}" | grep -Eq "${lazy_names}"
+	then
+		echo "$1 [Failed --no-lazy-load-symbols still used lazy names]"
+		err=1
+		return 1
+	fi
 	if grep -F "${perf_path}: " "${lazy_err}" | grep -Eq "${lazy_names}"
 	then
 		return 0
@@ -81,8 +89,9 @@ test_lazy_load_identical() {
 		return 0
 	fi
 
-	if ! perf script -vv -i "${perfdata}" 2> /dev/null > "${eager_out}" || \
-	   ! perf script -vv --lazy-load-symbols -i "${perfdata}" \
+	if ! perf script -vv --no-lazy-load-symbols -i "${perfdata}" \
+		2> "${eager_err}" > "${eager_out}" || \
+	   ! perf script -vv -i "${perfdata}" \
 		2> "${lazy_err}" > "${lazy_out}"
 	then
 		echo "Lazy-load identical [Failed perf script error]"
@@ -126,9 +135,9 @@ test_lazy_load_report() {
 	for mode in "--no-children -g none" "--children"
 	do
 		# shellcheck disable=SC2086
-		if ! perf report -vv --stdio ${mode} -i "${perfdata}" \
-			2> /dev/null > "${eager_report}" ||
-		   ! perf report -vv --stdio ${mode} --lazy-load-symbols \
+		if ! perf report -vv --stdio ${mode} --no-lazy-load-symbols \
+			-i "${perfdata}" 2> "${eager_err}" > "${eager_report}" ||
+		   ! perf report -vv --stdio ${mode} \
 			-i "${perfdata}" 2> "${lazy_err}" > "${lazy_report}"
 		then
 			echo "Lazy-load report [Failed perf report ${mode} error]"
@@ -201,9 +210,9 @@ test_lazy_load_mount_ns() {
 		echo "Lazy-load mount namespace [Skipped record or build-id cache failed]"
 		return 0
 	fi
-	if ! perf --buildid-dir "${buildid_dir}" script -vv -i "${nsdata}" \
-		2> /dev/null > "${eager_out}" ||
-	   ! perf --buildid-dir "${buildid_dir}" script -vv --lazy-load-symbols \
+	if ! perf --buildid-dir "${buildid_dir}" script -vv --no-lazy-load-symbols \
+		-i "${nsdata}" 2> "${eager_err}" > "${eager_out}" ||
+	   ! perf --buildid-dir "${buildid_dir}" script -vv \
 		-i "${nsdata}" 2> "${lazy_err}" > "${lazy_out}"
 	then
 		echo "Lazy-load mount namespace [Failed perf script error]"
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 57f975ec2c65..b4dc120f662c 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -69,6 +69,7 @@ struct symbol_conf symbol_conf = {
 	.try_vmlinux_path	= true,
 	.demangle		= true,
 	.demangle_kernel	= false,
+	.lazy_load_symbols	= true,
 	.cumulate_callchain	= true,
 	.time_quantum		= 100 * NSEC_PER_MSEC, /* 100ms */
 	.show_hist_headers	= true,
-- 
2.56.1.915.g69d5ec7298-goog

