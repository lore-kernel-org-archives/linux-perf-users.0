Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924402;
	b=oI9AUNc5rdNOBkdLxB768X60LyHrqt103rAzA721lkVyj6JZhwm8IunPvcjxFsa0crlU
	 pEwKZTajjrvQw3n4Fbrx3zT14qnLSejwenuHsIRTzokIgDunMTg2byPTJOTpEdat/Yj6W
	 I4b2ZOuXeupwU+LVLHTB85S/f/CQtQtsHJBNIt1MbHd3mj7lK5GaCkywxJfFMPt6yfl/S
	 6OIaHrcOiSFJ87WoALuhJ1AK4p++RY2zlrntqYpqQb9akNRIc4YOxkkYt2KDE20N9OEuI
	 eCgo0TIEMnyKaDKuvoGtY5buhXqZW6jHmBJ4gqC2d3whIY0Mnhcrc25c9B9njtMznbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xIj21XaZp33poo+w2kcTSA6PfCxeEvB5OKuDXeEnH2g=;
	b=PU7OWB1aT+MaNdgTuDpZ7FIdQwuFTq0WuhhUCuDDWOXbShisrxI2s/vrSm/vBazBs/82
	 kCTVfwIcBMxY3fHADoJrkHxJ7cKzFmtt4KJ3VJok1gSqTqx2tHmda2lDpUE8wqCoDez8I
	 CSPs5XITzuaNab+73uuI4siU3B6tttWZ1bEHiYDEXDfENvz20KUMrMt5OCtV6+AWEw+Ea
	 1QfoIHGICrwGgD6Hy7uwvSz9tuxfhEexTPQEtww0uzkn96c6kKRdfqsRRDNN4RiJommOp
	 NGZKQTnw9RNXCmMlUnq5klm04a2zGP3CxPcGXx2d/1xRwlOkEoT9w/BAZAlJjzrsoPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+sq9q1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E53D606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+sq9q1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF46B1F0092B;
	Thu, 10 Dec 2026 17:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924402;
	bh=xIj21XaZp33poo+w2kcTSA6PfCxeEvB5OKuDXeEnH2g=;
	h=From:To:Cc:Subject:Date;
	b=k+sq9q1kI8Rmp8omXp9XHAN4y4pCgvawc16oIkiEz4BFqjI48/0LHQpjCS3jXeCE/
	 gPrufApfYVovvHZGNMF7zAQteqZr2D1NOXVn+AvzkuI9EUz28aws8h/AtOtj6ihLbN
	 NovckodxaZExu7bkof1sq2CBeOmOH0wcwgPfjulwoVicULi9131nqRHJ3yCLwdHwss
	 RbM5J4fKg3D5ow2LiVpYu/calRt2Yd/v0H2DiHeCy752U/hEnv0n5Iq2Ka2zAvu4ME
	 akuoiXXbda0Y3MYfErmdCTYTjLqJbjDaY101BcYwCKdN8Nm5xeT0nuuOKjET1NUc4E
	 ZYETu/lGSmDDA==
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
Subject: [PATCH v4 0/9] perf tests data: Add build id and list tests
Date: Thu, 10 Dec 2026 14:39:40 -0300
Message-ID: <20261210173949.23322-1-acme@kernel.org>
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
v2 and v3 review findings, collected the review tags and ran the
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
 tools/perf/tests/shell/data_pipeline.sh | 461 ++++++++++++++++++++++++++++++++
 tools/perf/tests/shell/list.sh          | 120 ++++++++-
 3 files changed, 580 insertions(+), 5 deletions(-)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

-- 
2.56.0

