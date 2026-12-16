Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392503;
	b=Da4rBlMqBerxgGmhmmy2OQ8QqLHt3CYTiLG6oq4Op7ZtLFeo6C9IqoPMgH7/jNp5h5IT
	 1fV3sv5M7By+Wk3j3yJFPgYz5wtOZrVGUsDyIsLdNexil7crstcsjRX7IOuin0eXxTtYk
	 e76DrSMWq9yLHCFbxj5/GcaGqsOXu9RClf61Yg2hRctq/x1RrJL33RCgjk2XTepcTMq/F
	 ViXdB/KD3iBK/5jjKdQDXsY88D/3wAYvakXYQI3MlPywjWF4mviB8XE7UmVVdJhUuH5W9
	 /bRmyi7fr5NE5rqwBrmS1p6+rqAcA9UloSAezmHdDz1kfGfUG8inZgdQnFmZQPMAgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392503;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=67PGGLyOpOS6UFhkYNNM3McLr2NIudz936m7NSXQJ5c=;
	b=AVmK/5d4ZPCQRzDDI1BukJ4SZcrdOtq3LdmxWfKZccVWYIDe8Pa4pyFsVWCjc2oStlhD
	 5XteEL2tanALxc+vBckNuS3trH0/0oI0+0dFmozrkg4ecm3eHy7V3WpIxWITVkVkyFCsj
	 FyYFBXCHWCFLJ4PK1AAbUkHMjzNT+yNAwp9UxC3YfEM58KfXkf8DehMUgoTz8DMb0t71Z
	 srCGOvB0U/b7e77YSTYGMANtKqWvGcuNMQsHWuWMsiDfZu9Ok4QkYTgTKrNywZrGyPQ10
	 kbCvISIvSrv0QGsjCG4q2En/h8bcFXvzIhbSrDNnXQM/b3vBTokAiELBSp96575ccqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NiVK455l;
	arc=none smtp.remote-ip=95.215.58.253
Received: from mta1.migadu.com (out-253.mta1.migadu.com [95.215.58.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AE0606A322
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 03:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NiVK455l
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=w37WSEERpn244R9Eox7Vlu72J7d1XF8yulKd6lb3hhg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797392501; v=1; x=1797997301;
 b=NiVK455lc87STBdOKTbTrBtP0goa79TcfDSyyVx9i8JMrcQ65knEPiZhyMcpXBLzpPpv+MCu
 8paRxDJKPDQPhc1GN5aKzfcxhCNT8SPA7kp79K6E9gnzA+MlynJpxPoI5h/oHhwhCNsMQVZmBWr
 WMdEIKsV6bOCI0EpSCApoDeo=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5178c0dc09d81b31;
	Wed, 16 Dec 2026 03:41:40 +0000
X-Mizu-Trace-ID: 5178c0dc09d81b31
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	ljs@kernel.org,
	jannh@google.com
Cc: alexei.starovoitov@gmail.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	mhiramat@kernel.org,
	jolsa@kernel.org,
	akpm@linux-foundation.org,
	liam@infradead.org,
	surenb@google.com,
	david@kernel.org,
	vbabka@kernel.org,
	hughd@google.com,
	kees@kernel.org,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org,
	gourry@gourry.net,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when mmap_lock is busy
Date: Tue, 15 Dec 2026 19:41:22 -0800
Message-ID: <20261216034126.786115-1-jp.kobryn@linux.dev>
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

register_for_each_vma() walks every mapping of the probed file while
holding dup_mmap_sem for writing. As it visits each mapping it may sleep on
the mmap_lock of the owning process. Meanwhile fork() takes dup_mmap_sem
for reading. The semaphore keeps fork() from adding a child mapping after
register_for_each_vma() has collected them. But one process with a busy
mmap_lock can stall every fork() in the system.

Remove the semaphore and let the two sides detect each other instead.
register_for_each_vma() raises a per-file counter before it collects the
mappings. dup_mmap() checks this counter under i_mmap_lock after inserting
each child VMA, in case that VMA was added too late to be collected. On the
fork side, a new flag "in_fork" is set on the child mm's uprobes_state.
register_for_each_vma() checks the flag to identify when it has reached the
child too early. In both cases the breakpoint installation/removal is
queued on the child mm's uprobes_state for deferred fixup after the new mm
has been fully set up and assigned to the child's task->mm.

On a VM with 8 CPUs, a uprobe was toggled 30 times on a file mapped by two
processes. One kept its mmap_lock busy through repeated madvise()
POPULATE_READ and DONTNEED calls on an 8GB mapping. The other called fork()
and waitpid() in a loop and timed each fork() call. The data below shows
the median of the slowest fork() during each toggle.

uprobe action  unpatched  patched
enabling       204 ms     0.24 ms
disabling      256 ms     0.29 ms

With no uprobes, fork() latency stays within about 1% of the unpatched
kernel. This was measured with one process running the fork() and waitpid()
loop, and then with 8 processes each running the same loop concurrently,
one per CPU (pinned). Since fork() now checks the counter for each file
mapping it copies, both cases were repeated with each process mapping 1000
more pages of the benchmark binary separately. The data below shows the
median fork() latency.

forking processes  added file mappings  unpatched    patched
1                  0                      20.9 us    21.0 us
1                  1000                  133.3 us   133.9 us
8                  0                      45.2 us    45.6 us
8                  1000                 2199.2 us  2222.6 us

With stress-ng --fork, the difference between the kernels is smaller than
the observed variation between runs on the same kernel. The data below
shows the median bogo ops/s.

forking processes  unpatched  patched
1                  3438       3558
8                  18648      18670

This is a continuation of the series originally submitted by Alexei [0].
Patches 1 and 2 are x86 fixes from v1 that patch 3 needs. Patch 3 is new
and removes dup_mmap_sem. Patch 4 is the selftest from v1 with an
additional subtest to cover inherited perf events.

Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
I can rebase onto another tree if preferred.

Changes since v1:
- v1 kept dup_mmap_sem and avoided sleeping under it. v2 removes it so
  uprobes no longer excludes fork() (Lorenzo).
- No trylock or retry loop on mmap_lock (mm feedback from Jann, Lorenzo).
- The fix is now in uprobes instead of core mm (Lorenzo). dup_mmap() keeps
  its signature. task->mm is set where it was before. What fork() still
  does though is check the counter for each file VMA in dup_mmap(), queue a
  fixup if needed, and flush the pending fixups after copy_mm().
- Patches 1, 2, 5 and 6 of v1 are replaced by patch 3.
- Patch 7 of v1 is no longer needed. Breakpoints in the child are handled
  after task->mm is set.
- Patch 8 of v1 is dropped. v1 needed it because busy processes were moved
  to the end of the walk. v2 keeps the order, so it can be sent separately.
- Patches 3 and 4 of v1 (now 1 and 2 in v2) have updated changelogs but no
  code changes. Patch 4 of v1 (now 2 in v2) no longer says that all callers
  handle the error since handler_chain() ignores it (BPF CI bot).

[0] v1: https://lore.kernel.org/bpf/20261022015712.1297331-1-alexei.starovoitov@gmail.com/

Alexei Starovoitov (3):
  uprobes/x86: Finish an unoptimization which failed half-way
  uprobes/x86: Don't WARN if an optimized probe can't be written
  selftests/bpf: Test uprobes and fork() with busy mmap_lock

JP Kobryn (CrowdStrike) (1):
  uprobes: Replace dup_mmap_sem with per-file synchronization

 arch/x86/kernel/uprobes.c                     |  23 +-
 include/linux/uprobes.h                       |  32 +-
 kernel/events/uprobes.c                       | 154 ++++-
 kernel/fork.c                                 |  12 +-
 mm/mmap.c                                     |  12 +
 .../selftests/bpf/prog_tests/uprobe_busy_mm.c | 575 ++++++++++++++++++
 .../selftests/bpf/progs/uprobe_busy_mm.c      |  22 +
 7 files changed, 797 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_busy_mm.c


base-commit: d4c2f1852c7e4fac2c291eb804715c485a54ac01
-- 
2.56.1

