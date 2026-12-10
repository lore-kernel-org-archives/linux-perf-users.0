Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937595;
	b=Wgs1oGs6LdsaqC0dmSq/GkZ4LIrVAhxebx0ZYZ9FK+1B1zVgUzT6ZBdMeL2iD18vHh5O
	 7XL/34v2YNGMsvnZ9gbsRCOoPDH7ZCm1CsdcBV4OOkIxEIDC/OQYLAHSZ0Nf1NpsPAg9o
	 SjpLZSHTqNlFjGEBcsZVkOw63fmMl1hasMQ7sK5seZ3YcskwznGAfsMFQrMEJM6wsOtZZ
	 NFID9nNyEteAvUr3Z1dYOf3KQn8lNxRnvDigdAQlWrrjllLMitaiPfssf5SGYhzp2q+YQ
	 6IWIurZU0sMtrK71OWzv9jybYPBP/i6D8AAAH+9GwxA1h9SAzss8LOR77OJ+I57Yu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+viD3a97ya4CPRZmN92qIgBTcWC6FSauik4wL4T2V5k=;
	b=HagkBapTfDvkAy2IqnVSZhWq1JmjxjV/KDMrKKKPJ/ZtWVVoq7nveOpvJmDvHuPNen99
	 cKLNt9wm0sXz0q5zCuvX2zhObIzPXYn19NBwmqYU8EBXhYaZtNgmIjxk+NZJIa+15wheL
	 nH9yveF4xjMp4h+9xT+Kd+w68i/3FAPf3yyl4ZiAwsULgK9O51bkA2UGTNFNo5Oq3MBTT
	 Vqbf+kNhjIa/A2TzJKXKoBWmwW8X+Srl26OzNWicIwd+zurfZXJZEyOE0/TrXkPrzx0FO
	 nC6yC2sz5OmGl7Ks+98LHTggc+59MM0ECniTvsQoo+4t8jM7ckSIzyEAq7JxzT2F0HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cy/b6bf0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA13F606A325;
	Thu, 10 Dec 2026 21:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy/b6bf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5451F0092B;
	Thu, 10 Dec 2026 21:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937594;
	bh=+viD3a97ya4CPRZmN92qIgBTcWC6FSauik4wL4T2V5k=;
	h=From:To:Cc:Subject:Date;
	b=cy/b6bf0M4dhKQGJP5XmkNOpqJ7boYiYoCXwIIxJ1G9TvsEpFaRPsvHlPVw8Ng38V
	 hEqpe6Be8bWJYyvXAUNzaVhIIGfSIxT9hm9q4AG/FuBClxCl2DwLfvCkiNlMuHujyw
	 fG9vLZb3Y5W+eiRyATTKKsfbTI0m1Ks0LJuBy0256hp0zCgsktY8at42qQp7Mb0X1E
	 0duTU2gCKHxJ78oX/uAeX4bJtM3logYR85pY1U0xQ5o1TjDt87GVU1/kO3B/YfO9A1
	 Ua6t7qEcgaykb8hCA8LokE8GNY/G8GQ5KoVJuubpz5kwcDKard7SDg2E8HuiqxzUCk
	 5Lh2K7QbZRD4Q==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v5 0/9] perf tests data: Add build id and list tests
Date: Thu, 10 Dec 2026 18:19:39 -0300
Message-ID: <20261210211948.40826-1-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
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

What changed from v4 (sashiko review):

  - with-hits: also require perf's build id in the --with-hits
    listing, so an id-less hits list cannot pass vacuously (5).

What changed from v3 (sashiko review):

  - with-hits: require perf's build id in the full list and count
    only id rows in both listings (5).
  - list options: fail, don't skip, on a failed capture; exit 2
    when every subtest skips (9).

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
assistant (OpenCode): it drafted the tests, processed the sashiko v1,
v2, v3 and v4 review findings, collected the review tags and ran
the validation above.  Every commit was reviewed and run here
before posting.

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
 tools/perf/tests/shell/data_pipeline.sh | 463 ++++++++++++++++++++++++++++++++
 tools/perf/tests/shell/list.sh          | 120 ++++++++-
 3 files changed, 582 insertions(+), 5 deletions(-)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

-- 
2.56.0

