Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692669;
	b=P/snylXECECkf9/zGxFERPe2W7+zIOu3b/IuY9M2xD6a4PDQkLgrVEtj+p2TcNkHkRrM
	 Qvd+mD4TwGvIFSDyCW4u55V3JVLi2gW9DP/KXNdO7J4ULC3dMitQxtvnFURuhskC96R+N
	 fENiB1OScMXGEs7kxJLwgtNH2zwbu7OePGdob7z8431BpfSJ5sl4vQH6l4hnjSR6fzRlX
	 x31R0PuiUtPaqmpM3pr7e1tC/Xqu2Th6//ATAcQcfRdi91olrYw3KF3KDjjhWZ8gm91z9
	 XnVpKhCUWuht3iKBsSZNgd6ygANc+RZdKjlK90TXiEEGkh6rTv+FlW0WuotovTyWukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+j41PYUxp8qqxSIRvTb9fp5IZIC7HuCC1yv3nXuJrlM=;
	b=Enrz/vRNVv4LjMvbhqjuryObGaRNJJ2WiuWcOg0EDEmpXxlqq7YDZKC0iwx6PBjPLc9a
	 /2ujY7R8SqzDD9Qm1HVwv9dnDgAqX/HWMp/li3F++l7wb5B5TUfJ0VjpSWDo2OlAIdNiO
	 Xn+QVexgTnZ1+j7SCOW3Uzi3Rs2rhG8BnjvpRHGlmlFt8G+o9Fynpof9UCOTbcwIULbtm
	 vT1Y0+UONdNilUAUAydrfaQ0ILqSQA4ds4eFUYFU6+61TX085HA8lvdKPVzmYkumMnbxm
	 pd28+Q9mwgf1FAW8fPUdZlI7o5Y9v1+v+z7GpmPvkogiFtpGHqEE2UDi3LLA6Vy+DoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngvQWAE1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1D0606A338;
	Tue,  8 Dec 2026 01:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngvQWAE1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006B01F00936;
	Tue,  8 Dec 2026 01:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692669;
	bh=+j41PYUxp8qqxSIRvTb9fp5IZIC7HuCC1yv3nXuJrlM=;
	h=From:To:Cc:Subject:Date;
	b=ngvQWAE1VH2qMn62KfQs6Zd7FyLgQUhjwTw9JE/6eyh0+zmu1uniGWUq1xe/fJHEf
	 WiCUo/ii170uKKp8qrRjXLGCD1+qFu8t5PXSAyBVg9Z9o5NXToE+tADvaSJHm7VhLN
	 7uz4uV9vXuBRI1mI9RcLoFsOfiViQ36har6B8lGLldUKFcfSCjQZeYyu+4vvOj0HT7
	 ++KiH8jtZeYo4apw+n+CsHINVDoTJTA+oe/THiiHA8WnvO6WYOIrWuFsYYrXyRI5re
	 yhNWsq/+/BD9th+mMTcPVhusIZGuMUpHtLlq0i6NycQJcn3Rf0bc+EogiwwGj82RiA
	 1rixE3bddbnDw==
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
Subject: [PATCH v1 0/8] perf tests data: Add build id and list tests
Date: Mon,  7 Dec 2026 22:17:35 -0300
Message-ID: <20261208011743.17148-1-acme@kernel.org>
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
data_pipeline.sh; no production code changes.

  - archiving a recording, buildid-cache --missing and --purge-all
    (1-3).
  - buildid-list --with-hits filtering and --kernel-maps listing (4-5).
  - inject -b with a build id list and the --known-build-ids override
    (6-7).
  - the perf list options, including the task-clock software encoding
    and --details (8).

The full script passes its 8 checks as non-root.  The isolated coverage
gain is 172 lines.  The local review findings are fixed in place: the
empty-map and failed-option cases fail instead of skipping, --details
no longer keys on an AMD IOMMU-only format attribute and two dead
checks were dropped.

The tests were developed with an AI coding assistant (OpenCode): it
drafted the tests, processed the local review findings and ran the
validation above.  Every commit was reviewed and run here before posting.

  perf tests data: Archive a userspace workload recording
  perf tests data: Check build-id cache missing entries
  perf tests data: Purge an isolated build-id cache
  perf tests data: Verify buildid-list with-hits filtering
  perf tests data: List kernel map build ids
  perf tests data: Inject build ids into a recording
  perf tests data: Override injected build ids from a list
  perf tests data: Check perf list options

 tools/perf/tests/shell/data_pipeline.sh | 460 ++++++++++++++++++++++++
 1 file changed, 460 insertions(+)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

-- 
2.56.0

  perf tests data: Archive a userspace workload recording
  perf tests data: Check build-id cache missing entries
  perf tests data: Purge an isolated build-id cache
  perf tests data: Verify buildid-list with-hits filtering
  perf tests data: List kernel map build ids
  perf tests data: Inject build ids into a recording
  perf tests data: Override injected build ids from a list
  perf tests data: Check perf list options

 tools/perf/tests/shell/data_pipeline.sh | 460 ++++++++++++++++++++++++
 1 file changed, 460 insertions(+)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

-- 
2.56.0

