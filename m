Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402339;
	b=yJj0xm6zLCErFwdldbK3AsGQWkKZMRdhs12sRjFzDQ7STYYCUTcb7qqb9dxSeRribK5j
	 8fqQFNUahDNvMA/YpfuGexBWP8WEqG5wGcw4VwW8J96tKlF0pkcfg2L1jRqRUgFWJc/US
	 0SuBAs3o7kSJnbodVSC/Ku47sBctISx80QpdJJ/1F2psbWfbVzdSZ5uDpp2UzybkTl1m2
	 xtH8Zy2Z2xvjn07ki5T0Wl0e3lVYgospgsrJa0Ez2Wa7sC5ylBd+IzcGETZkCDpcEvNsn
	 WJBdC+ZYl35DYZ3Mdap0NLfqvc6+kkFEvC+ccoRm2fsIwfN2IU9woGIPGCvgqNxJlaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3wR0/oLt3GEaD3dqWebldovV8XEpw76KtaHYjTYOiZk=;
	b=ivkA7bOpkXVxT4IZiDreOabXhhwd4amOGqeaR7vihgj3W0kPMRxYPUO/U2bj5U/1zQSZ
	 iYQ04esNSrGSuLaLz+rZofzxU+J9AK85a/H4QVBQ3defdHGy1EnVpjl7FFAtQg86rANrz
	 FCLgpHDd9p6kku/pYCjX8XnzjtO4smZ+BIR4y3csdTL+JVFrGzgxAQSNROr9p3xbBFg5j
	 7RhZzbU4rKXMbYEzqzRoJIrFxhzKFl8xTbNqGgVGvrlSjA8HefZ+PSTcNrUwJv6Dl2WKq
	 mS8WH3x89HXIgnpC7lnoEbm+xKWQdeIciuFTbWxmhk0NytJe9HYft5cC8H5ypRmTGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pYyemb4O;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6B9606A327
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 06:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6B9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pYyemb4O
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1901156eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797402337; x=1798007137; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3wR0/oLt3GEaD3dqWebldovV8XEpw76KtaHYjTYOiZk=;
        b=pYyemb4OeOD/u3cVrVnUTORGYBkJotNueXCYa3pD+0vs4iSFWUeua9iTZYKSoxUZbk
         P8FDRH4dYcNWRmVceoaCKdzf34d48Nia7pGmrSKMUeeaMJZ5msUPwBT0ybXN4vOn6yht
         9/nkpj0PiYi35k0mrSUrZOt00osqiazS5RXJY+E9/MbrXrOU5CeKg1YJjbk8NzgZF+vD
         Q0fkjkz5e4SGb1yXNoNjyG/2UjlnQlvphIc4i5LzWqnP6QvEGGNd4enGYpjIOr+00Q9B
         mT4Yz/rR1tO+oAivGiH3LE/6ObwD8P5CQxkxctmpPqeePrac3Awc9c9a/rwnDZ+feMQZ
         qibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402337; x=1798007137;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wR0/oLt3GEaD3dqWebldovV8XEpw76KtaHYjTYOiZk=;
        b=zJScJNMGRJPsRir4PehUhiMb2t7Aa9Vx3h6rE+G9xaC1krZc8idocIO6aPMrWfx8f5
         uvB4R5b1mjYj0gsklqp9fWffiMu9BSsFThzxzMzCK3sPQoqFsCoppBqG36+RdGWoXwqI
         O+mBLkNKL1jkQzbpvHkGoQ4Uv/6nKQl2aWtbSCyGAhFWGdKxRsQ9t9VJZKwFJO1P82yn
         Op2haTVXwqJHd2tIk4GoGsfwEMMnxd3WyYAnM4TSTR8xpy36oCG0igACDR5kcQEKiCPH
         aXMoU5+Hw8KzCYPqu7q5SOWv7K0UjEAewC9GsIPgIZ/yi8v1Ra9TnsdKtXVvpyv+btyf
         Yy7w==
X-Forwarded-Encrypted: i=1; AL+hErFywbNnBUNSdnL5QZ7qUHDWEQU9IuL0eF6f5YNrm/hrFtIMFnlppulCCfbRg2MauGSaD9gWD+r3TWc1KJj9zziV@vger.kernel.org
X-Gm-Message-State: AB4q+uG2Ln6KdNvnU4Sash8QOsA7pu+wbSnibl6F2jRAwqmf/WtDG8Ox
	+umEaJO5oA0Y2nQqMXwKm5wByOs+vkWJNo5c23QuatHj+JGfDMb3/ccsUECWgPLO+Y4+ZQpUsz/
	WCqf5oMQvvA==
X-Received: from dlbqd24.prod.google.com ([2002:a05:7023:b18:b0:1b6:1a01:22a6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:221b:b0:1b5:43d8:b82a
 with SMTP id a92af1059eb24-1b85744d247mr1744687c88.9.1797402336927; Tue, 15
 Dec 2026 22:25:36 -0800 (PST)
Date: Tue, 15 Dec 2026 22:25:29 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216062531.488569-1-irogers@google.com>
Subject: [PATCH v2 0/2] perf/bpf: Fix BPF program inheritance and overflow races
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

This two-patch series fixes pre-existing races, cookie handling, and a
reference leak in how perf_event handles BPF programs attached to
non-tracing and tracing events:

1. perf_event_alloc() / inherit_event() / perf_event_set_bpf_handler() /
   perf_event_free_bpf_handler():
   - Skip inheriting parent_event->prog on tracing events (tracepoints,
     kprobes, uprobes), where copying event->prog without attaching to
     tp_event->prog_array caused child teardown to detach the parent's
     program.
   - Move non-tracing BPF inheritance out of perf_event_alloc() into
     inherit_event() under parent_event->child_mutex, and serialize live
     attach/detach in perf_event_set_bpf_handler() and
     perf_event_free_bpf_handler() with event->child_mutex (releasing
     child_mutex before calling bpf_prog_put()). Final teardown in
     _free_event() runs with refcount == 0 and uses an unlocked
     __perf_event_free_bpf_prog() helper so perf_mmap_close() ->
     put_event() -> _free_event() does not invert mmap_lock ->
     child_mutex.
   - Copy parent_event->bpf_cookie alongside parent_event->prog under
     parent_event->child_mutex so inherited child events consistently
     preserve the parent's BPF cookie for bpf_get_attach_cookie_pe().
   - Moving inheritance out of perf_event_alloc() into inherit_event()
     (after all fallible allocation, PMU context, and orphan checks
     succeed) eliminates the bpf_prog reference leak on
     perf_event_alloc() error paths.

2. __perf_event_overflow() / bpf_overflow_handler():
   - Avoid dereferencing event->prog->type outside an RCU read-side
     critical section in __perf_event_overflow().
   - Check prog->type == BPF_PROG_TYPE_PERF_EVENT under rcu_read_lock()
     using smp_load_acquire(), returning 1 if event->prog was
     concurrently cleared so samples are not dropped.

Changes in v2 (since v1: https://lore.kernel.org/r/20261201071653.827828-1-irogers@google.com):
- Rebased onto torvalds/master (v7.4-rc7+).
- Patch 1 (from Sashiko review feedback):
  - Dropped synchronous synchronize_rcu() in perf_event_free_bpf_handler()
    to avoid O(N) RCU grace-period stalls on task exit for programs with
    sleepable async callbacks (bpf_prog_put() already defers freeing
    behind RCU / RCU Tasks Trace, and RCU Tasks Trace grace periods
    imply classic RCU grace periods).
  - Replaced lockless RCU inheritance in perf_event_alloc() with
    child_mutex-serialized inheritance in inherit_event(), preventing
    torn (prog, bpf_cookie) reads when a parent event detaches and
    re-attaches a different BPF program while a descendant forks, and
    removing the perf_event_alloc() error-path leak without moving
    perf_event_free_bpf_prog() into __free_event().
  - Added an unlocked __perf_event_free_bpf_prog() path for final
    refcount == 0 teardown in _free_event() to avoid mmap_lock ->
    child_mutex lockdep inversion via perf_mmap_close().
- Patch 2: unchanged aside from rebase.

These issues were identified via code audit and Sashiko automated
review while developing perf/BPF changes; the fixes, regression tests,
and changelogs were drafted with an AI coding assistant.

Testing:
- Build-tested kernel/events/core.o (W=1 clean) on x86_64 across:
  - CONFIG_BPF_SYSCALL=y + CONFIG_EVENT_TRACING=y + CONFIG_BPF_EVENTS=y
    (with CONFIG_PROVE_LOCKING=y and CONFIG_PROVE_RCU=y),
  - CONFIG_BPF_SYSCALL=n,
  - CONFIG_BPF_SYSCALL=y + CONFIG_EVENT_TRACING=y + CONFIG_BPF_EVENTS=n,
  - CONFIG_BPF_SYSCALL=y + CONFIG_EVENT_TRACING=n.
- Runtime-tested in x86_64 QEMU/KVM with CONFIG_PROVE_LOCKING=y and
  CONFIG_PROVE_RCU=y using targeted C regression tests covering:
  (1) inherited tracepoint BPF program continuing to fire after an
      inherited child exits,
  (2) bpf_get_attach_cookie_pe() returning the parent's cookie on an
      inherited child event,
  (3) concurrent sampling overflow and bpf_perf_link_release() detach
      stress loops (40 iterations),
  (4) concurrent grandchild fork() racing with rapid detach/re-attach of
      two distinct (prog, bpf_cookie) pairs (zero mismatched pairs), and
  (5) perf_mmap_close() -> put_event() -> _free_event() teardown on a
      BPF-attached event under mmap_lock (zero lockdep/RCU splats).

Ian Rogers (2):
  perf/bpf: Fix BPF program inheritance races, cookie, and leak in
    perf_event_alloc()
  perf/bpf: Fix racy event->prog dereference in __perf_event_overflow()

 kernel/events/core.c | 116 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 98 insertions(+), 18 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

