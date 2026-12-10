Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922300;
	b=gL7YbZ2C/RPgSD/SIYipMoZJxZrXpAgrl6sG3pRgD8pJ/rBJN7mBMNSxYvo5p82wKmI9
	 COnuxKsLEjJqCEzzZQDjooFVt+XoTFnzlGagGHMZKUcVG92vhS6mvMPtteNTegGzBIGDE
	 RzXjptupA1KwJ4LK8d6M0b6eHJREaqIp7LH1tbmE6q98O62fUgiOBVHhP2PKu1C+Orbo7
	 hOs2sl0Peary1+KuqPu1hjrtB8K8HV+UKHK5IH7hP2Q7vG+jqiVdQskXHnv96pY8KDv01
	 VJL2XzWGMd3mxUZWPrrNLwnYrvGshw63Omd63xwrPWql+W9LvSu358y8wd7Fxk+lNSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922300;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=coqbr2P0XAXAYYpl6wFSfN8YYwaWOAkfb7GsRvU794c=;
	b=cUf9XOM1K/skzz9/KusGBLDCTSrLRmRzIF0tRKQIWNJGwZ5cgP4SjvwQVE4OdqLlSh44
	 q7bepj/4JRG39WLOq8zDsMqyoP0W9ZzguqgMoJETpVmFlTtSd+LBJoyG81G2jV8NJJB3L
	 IBhPoC0GU0mLpbxEYd+VOD9BPL3EtDbisFNuIi6IAI0IS+e3QOvrEUGcAaX2lNnCWbwiJ
	 npWTrTtSDTkLgEl2AN3ksEzj7Ro/0FcBixNwTOiyZy03MLqLg8XruT3eOuohOzzDXRjDc
	 W5/YQId1lvDcH17rCQj6gB8N6xf1Fksn0++PMkA9RwCjfZfx9sG1/2qOzTpba/al7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFiuZxRs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB62F606A32E
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFiuZxRs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8215B1F00A07;
	Thu, 10 Dec 2026 17:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922300;
	bh=coqbr2P0XAXAYYpl6wFSfN8YYwaWOAkfb7GsRvU794c=;
	h=From:To:Cc:Subject:Date;
	b=nFiuZxRsT3bhu2UasGxR6vmDVViCv/JRmj5vT3Qlhams16t1HuWWpLBStTL7vTsrA
	 pBkhizLX2zFi+XOo5ACHLRel+B+E+qlnfCE0tr/doFR09+fuVyZC30CXoCw0o4N9lL
	 kdAAu+2aPC/a8Qax/jRbYlJJy0aZxrksFhMuubpsfgmHyVh8wodiOltfElv+yMyiBR
	 E6tIr3aClbGWwf26jfPvi7FL+4T8nEzfNTsTYUjx2VvYZ0Z3+XgNQXt3npVuRkFFi9
	 B10KglqGN18EOm+TZhw1+cXiNe+LUP4XB5UklkqWQ9NIjkzRPpCNa5nqoHntonvORp
	 SEVAg0MuCNSGQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v3 0/9] perf tests data: Add build id and list tests
Date: Thu, 10 Dec 2026 14:04:40 -0300
Message-ID: <20261210170449.13260-1-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Arnaldo Carvalho de Melo <acme@redhat.com>

Hi,

The coverage analysis showed that the data pipeline around a recording
- archiving, the build id cache, buildid-list filters and inject - and
several perf list options had no shell test coverage.  This series adds
data_pipeline.sh and checks the perf list options in list.sh.

  - Fix --known-build-ids truncating ids to 10 bytes (1).
  - archiving a recording, buildid-cache --missing and --purge-all
    (2-4).
  - buildid-list --with-hits filtering and --kernel-maps listing (5-6).
  - inject -b with a build id list and the --known-build-ids override
    (7-8).
  - the perf list options, including the task-clock software encoding
    and --details (9).

The data_pipeline.sh checks pass as non-root (7 checks), as does the
extended list.sh test.  The isolated coverage gain measured for v1 is
172 lines.

What changed from v2:

  - Patch 1 fixes the --known-build-ids truncation the series used to
    work around with a 10-byte id; patch 8 now uses a full 20-byte id.
  - Build-id rows are matched on the rest of the line after the id
    column, so paths with spaces and id-less rows parse correctly
    (patches 2-5, 7-8).
  - The inject test runs readelf under LC_ALL=C and requires the exact
    id truncated to 40 hex chars (7).
  - The perf list test moved from data_pipeline.sh to list.sh; the
    deprecated listing is flanked by two plain captures and only
    lines present in both are required in it, so a dynamic event
    appearing or disappearing between captures is not reported as
    lost by --deprecated (9).

What changed from v1 (all from the sashiko review): the cleanup trap
is installed right after the workdir is created, a wrapper-script perf
skips instead of failing, build-id rows are matched by field (the
printer pads the id column to 40 chars), --with-hits rows without a
build id are skipped in the extraction, and the perf list comparison
runs with --no-desc.

Athira Rajeev tested v2 on powerpc (ppc64le) and gave series-wide
Reviewed-by and Tested-by tags, collected on patches 2-9.

The tests and the inject fix were developed with an AI coding
assistant (OpenCode): it drafted the tests, processed the sashiko v1
and v2 review findings, collected the review tags and ran the
validation above.  Every commit was reviewed and run here before
posting.

Arnaldo Carvalho de Melo (9):
  perf inject: Don't truncate --known-build-ids ids to 10 bytes
  perf tests data: Archive a userspace workload recording
  perf tests data: Check build-id cache missing entries
  perf tests data: Purge an isolated build-id cache
  perf tests data: Verify buildid-list with-hits filtering
  perf tests data: List kernel map build ids
  perf tests data: Inject build ids into a recording
  perf tests data: Override injected build ids from a list
  perf tests: Check perf list options

 tools/perf/builtin-inject.c             |   4 +-
 tools/perf/tests/shell/data_pipeline.sh | 466 ++++++++++++++++++++++++
 tools/perf/tests/shell/list.sh          | 107 +++++++-
 3 files changed, 572 insertions(+), 5 deletions(-)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

-- 
2.56.0

