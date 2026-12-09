Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855328;
	b=hDdnmOU5hIKi1jTCFl7b/iiWXmbFuAyd9FlcWwEHGE/dv1BmnldjJag9QwvjzStMxbnE
	 DMs4ZbGqQwo1COu8/7vToQKTHmp8Exwlx3YSlpP3I+i6UU/cFU84egcJsUR4uJqeP3uKf
	 LyHJqbe0OqWlrUUfsTeQADBbYXaPTmfhfIZz7DJEifjJDEsXO8RobT27xqJEANzAjOzJ5
	 kgLMFYaP9ADAu0CFeZpE1iWSbiulysS3PBEyRSZPjtV/fAMPBz5sOXtGE8frcDpMI0z7x
	 xFcyChBP87mZUBWKbe45FKuDxQXNT5CkbR472KPygkhHMO3RiY7so1gTM9bD9wkcCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vYewk14q+/XVw3qXCjJNzd/Da6vPG9G6ZRM2B9EgPrs=;
	b=yxjZM0u4InN3agas8Vrfq/NBZPMgVgu0lx12EZk6F9obrp64QNIg3mnALfCfu2Cwlhpa
	 PPTbYSTTc29a+53u49WgxhmJ94YhZ7DcE/APUuSUw4uyH3jEr3pPIRg87aK8nt93YHC1k
	 uTZS0vLwnSMcqYM/LWD8ioc5+kc9oo5nzGuuBAOfGhRalZDhSjGm6Dcn7R+RUpB2jhPMp
	 G/pdETrEoWNSAGEv4VzB+ZdEtgj6n39iokZ7hT9qugb85w8ujvazIKjUxXIEAkMMC9aql
	 KsEuX7W4wWj8zFTvK6e+0v0ZK1yXlobeKmZJH9nJt91utkvFIxXkdx7GNXLIEVbcobA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H73EALei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E5A606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H73EALei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3F41F00936;
	Wed,  9 Dec 2026 22:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855328;
	bh=vYewk14q+/XVw3qXCjJNzd/Da6vPG9G6ZRM2B9EgPrs=;
	h=From:To:Cc:Subject:Date;
	b=H73EALeiAnCQA9DTJdd2MhbI3dSGdCByvkgcnJspF2EMhFjbEaCNxlOjEXhZphxkr
	 UZ25l4HNqKh/3he2HMVXjhLi22kF7XZ6ME6t1oNphBB3nrOr4Ib5DR1Rjv6knLk0So
	 NRSHXKrkLjKNrPjvMyjU/OLr+TSOiEG8T/j/UM8e1q75vVZymWVEFsCXtGoRDmQIqJ
	 dqNx3/+eqpVBUzcrpzDZIvcycIl5PXZJqh6vJuWjtZWcmO9pyh8f9IEpWVn36eNsp1
	 TnRcoWCGJlrkjTgLgX0UM35NErmNFUdlRfFMTnml5etNlvwzpP/sqRf8eyMsguRJ+8
	 zlH74e+fISTSQ==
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
Subject: [PATCH v2 0/8] perf tests data: Add build id and list tests
Date: Wed,  9 Dec 2026 19:28:30 -0300
Message-ID: <20261209222838.8086-1-acme@kernel.org>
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
data_pipeline.sh; no production code changes.

  - archiving a recording, buildid-cache --missing and --purge-all
    (1-3).
  - buildid-list --with-hits filtering and --kernel-maps listing (4-5).
  - inject -b with a build id list and the --known-build-ids override
    (6-7).
  - the perf list options, including the task-clock software encoding
    and --details (8).

The full script passes its 8 checks as non-root.  The isolated coverage
gain measured for v1 is 172 lines.

What changed from v1 (all from the sashiko review):

  - The cleanup trap is installed right after the workdir is created,
    so a mkdir failure or an early signal cannot leak it (patches 1,
    7).
  - A perf that is a wrapper script (Debian's /usr/bin/perf) is
    detected at startup and the script skips instead of failing (patch
    1).
  - The build-id rows are matched by field, not by the raw line: the
    printer pads the id column to 40 characters, so shorter ids broke
    the single-space substring greps (patches 2, 6, 7).
  - buildid-list -H rows without a build id are skipped in the field
    extraction, and the single-DSO case skips instead of failing
    (patch 4).
  - --kernel-maps accepts the /lib/modules file paths of resolved
    modules; only other paths count as userspace (patch 5).
  - The build id length checks accept any hex length, the readelf
    comparison takes the truncated prefix perf records, and
    perf report --header-only failures are caught instead of masked
    (patch 6).
  - The 10 byte id comment now says it works around a
    --known-build-ids truncation bug (d9f2ecbc5e47fca7), which is
    filed for a separate fix (patch 7).
  - The perf list comparison runs with --no-desc, since descriptions
    embed live sensor readings that can change between the two runs
    (patch 8).

The tests were developed with an AI coding assistant (OpenCode): it
drafted the tests, processed the local and sashiko review findings and
ran the validation above.  Every commit was reviewed and run here
before posting.
  perf tests data: Archive a userspace workload recording
  perf tests data: Check build-id cache missing entries
  perf tests data: Purge an isolated build-id cache
  perf tests data: Verify buildid-list with-hits filtering
  perf tests data: List kernel map build ids
  perf tests data: Inject build ids into a recording
  perf tests data: Override injected build ids from a list
  perf tests data: Check perf list options

 tools/perf/tests/shell/data_pipeline.sh | 498 ++++++++++++++++++++++++
 1 file changed, 498 insertions(+)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

-- 
2.56.0

