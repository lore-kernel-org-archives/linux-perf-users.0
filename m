Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598324;
	b=W5yJ+3UErjsDzE1tERF06puW1OvmXS1+Am4jjnqZoOpW3at3XaSjh8uscfJQyIXlA6VQ
	 U0IYz3keqT4V06/fgMtjyorT95ElcUrZWICNeW1o5ooKYJy3XEF3S6WKh70fNUW5B5tg3
	 1YhNElR2D473SbZp1t9xhC7JQsgedHaLhdIWDD7gR4RZyvEuF1913i86NeAtHms27Klcy
	 ysFtoTSAXunDMIT3J7IZm1c/N0Jzam7USpLk+FBVHH8jnrmWgHqh/a3Jj4LbqsZfOabC7
	 wt2s6YzisR7qUbqasAA8Yp9BFTjeLTWm1AvQGQIh9iI7c4SyOwLbN6LP2rzTFo8+izA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yS00NMBAwPUhB5zuHgIYPxUf89r5ntYWiEollWbJRXw=;
	b=HrncS6xT7b5obAqBD29zuaPGFhRW3CoNcmFNPQEd2bpcq6ORRZzXGsUqD7TPdH5od4Ol
	 ErjigUCEf/9MjkQ60Ab3UcRIRRUdTEdi6dXtHuhjBrmWSwaqvTxHbDNHN4w7M/34NHvxQ
	 GBil3AWKR5cqBXHvqoc5KMs5uhopO7eeoO28xk4mL5vDwxR8UGcOv9hqVcqB54YZOy2oK
	 iAayZ0xCP55eaIAJa46qTJYgHnlTYeoShUiyHHTzsIUog1NqivNg5tuU/8mIP7zje1kVL
	 WSYk+VyhzsnB1bvHTjqnZ32gfcp84KEVtBfcZfnbtD3+PxgEJncuHCcC7sXR6MSr6UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX8f2P+8;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA8E606A6AB
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 12:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA8E606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX8f2P+8
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b984e34ebaso725244a91.2
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 04:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598323; x=1798203123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yS00NMBAwPUhB5zuHgIYPxUf89r5ntYWiEollWbJRXw=;
        b=EX8f2P+8DoVDO4r8RfrsKNiKBxXef8k68YvKI+B1jOSlzVksIkMdWVPwtWUPKufypR
         GoXjnwTrTmibLzK+bCmmE51DVJPQN32GlmL4kcTG6Zg5lOMdT6U6I/74yzMohhfUgCXR
         0AyqdtjKKArYYQt3Nz71ixkXPP/0QI3iPUe+BxalEud+Ch3ac7QbbsNW8+U3ooN2RhmM
         OdDs0kfi2YOLeTpb4GTokc146DE+5FiE5z0sODqrZcXTfVHK7YMSJ42wZ2WHYSLWv7M9
         faCVDrE9PdjttwE4ZzRwghJqa/DCxz+gX3fK+qd0lndmJHjoKx+5AQG+/K2Hvh47yH+g
         iNtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598323; x=1798203123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yS00NMBAwPUhB5zuHgIYPxUf89r5ntYWiEollWbJRXw=;
        b=rdxYJEt8JqRf9fZyGVcoKgXPxV7OnOVp7jvZM1JUZGUA2dLe/eMZzrLZxQuxhhRzCj
         QB/ruQ150qplsgn8pTebB/qMkeXaql101eCXvklybIDg3vaSpTyoeS64m6HQApK6rLx+
         Qsv41q65md7xkbSCwYUx5Jxi5WOZd+ZIZMbDNPR3jJgjCGH/YIwKQLoIZbW9m0j0/4aZ
         1ObouvCjSkiTdnc37/AL2hOQIiAtuLxCxhCL58kpjgdescH52IdezSFUET7zMvkYRELg
         4M0Fcyaa2Aip+0UkWhnL3lT6CcEV3IV9coFGC1CYzK12NC4vz/stseEEvS695Lg4Xr4q
         UPCA==
X-Forwarded-Encrypted: i=1; AL+hErEntecYhbcCDtl2sKClKgZkT9SmO4Krsn/7o+MykCGjwjA8DMiz838WLswC0MbwpbQGmiPcaxq9ZE+jYfouSmyH@vger.kernel.org
X-Gm-Message-State: AB4q+uHY3Xsca0LFnZp+Qn7vcaJi/HkHQx5ZwZP2Xy9lYUM2TV4NcHcy
	pTf9vQQg+v1S7Lc7rYqc6v56g5OcfqgtIIW3EGutesiYd8IR4ZkijwPN
X-Gm-Gg: AZFdTZdRV/rPIgHUi/TS+7Ug7NjKzvsxKEo6wDBtSZ8yjDuNMgTt3NYe24sGECWAk/I
	HNeW7MTlPHd67sAVUzD74psAFKou0JsvovIrtW6w79LN8M2RvhE3zVL7YkJ4fRAN4HBao6psiQl
	EZJxnlNl5i5TaNdH8lDc5LTVKv6VylpeQUq5qScVzv4j1M5w6LSZEuDyc0fgQAHuPxfPyd43h64
	9V4bk49VVmtaSfyuIGsCUGJRycfhhIFcPUXuQqYSYzFatwkmPfVE/bn4IoQwbGUCKlrdJNxUZh1
	S2kRXUQ9MxHgFr38dovwkedllWLv3NxHxDiSRHm6gglH96hJPY8W7i8HIRfJG/DfACknr0AaWg9
	7RNSvgFGF5Krd5ki2JZuPP6OIiVJ8BqOCXdSwFzV3AZ3TU7lAHvlI5Niy2OyYj72wS2Z1fXHEn3
	Fvxy6kV0XwCil/tpApkNwT42rN9iNz/NnQoO1AzT/eEUlns4dsef356TQmMyWdSwNSxFB4I7zRv
	P3/Ml+aZrLq8X5avOXiSyEx/sL7AnNvAjS8WgkXiU8vYxDWYxUBZyQEoE8Mt9ps1MMDh3Xb5vsP
	DYgEWPccosHMt5p1nk3hXOYOBjuM/BWxc/6BcndbKRlSzd08nw==
X-Received: by 2002:a17:90b:3886:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b9701cc9fdmr4479568a91.18.1797598323287;
        Fri, 18 Dec 2026 04:52:03 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:25af::3c1:10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9898f1e30sm2473472a91.1.2026.12.18.04.51.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:52:02 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: perf: after a fork, perf_event_open() puts a group member on the wrong task
Date: Fri, 18 Dec 2026 20:51:48 +0800
Message-ID: <20261218125148.45867-1-dingf3ng@gmail.com>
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

Hi Peter,

A task opens an event on itself with attr.inherit and forks. If the
parent then sleeps past the child's first turn, a later
perf_event_open() with that event as group_fd takes the child for the
task of the group. On v7.4-rc6 (x86_64, one CPU):

  call                              documented   inherit=1      inherit=0
  member for the parent             fd           EINVAL 42/50   EINVAL 0/20
  member for the child              EINVAL       fd 41/50       fd 0/20
  member for the parent, child
  exited                            fd           ENODEV 35/50   ENODEV 0/50

The leader's own count stays right.

perf_event_context_sched_out() swaps the parent's context with its
child's clone when they switch directly. After the swap, the context
that holds the events with a file descriptor belongs to the child, and
perf_event_open() compares group_leader->ctx with the target task's
context. When the child exits, that context goes with it, hence ENODEV.

The parent-child swap comes from 5a3126d4fe7c ("perf: Fix the perf
context switch optimization"). Before it, only clones of one parent
were swapped, and their events "can't be accessed individually with an
fd", as the old comment above context_equiv() said. In 2014 you kept
the swap against Jiri's revert because without it pipe-test gets very
expensive. Dropping it would fix this, but it would undo that.

A fix that keeps the swap would have perf_event_open() give the
parent's context back to its task when it finds it on another one. I
know of no way to exchange two tasks' contexts outside a context switch,
though, and both tasks may be running. Is there a better way?

Reproducer; on v7.4-rc7 it prints 41/50 and 43/50:

#define _GNU_SOURCE
#include <errno.h>
#include <linux/perf_event.h>
#include <sched.h>
#include <signal.h>
#include <stdio.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static long op(int config, pid_t pid, int group)
{
	struct perf_event_attr a = { .size = sizeof(a), .type = PERF_TYPE_SOFTWARE,
				     .config = config, .inherit = 1 };
	return syscall(SYS_perf_event_open, &a, pid, -1, group, 0);
}

static void spin(int ms)
{
	struct timespec t;
	clock_gettime(CLOCK_MONOTONIC, &t);
	long end = t.tv_sec * 1000 + t.tv_nsec / 1000000 + ms;
	do clock_gettime(CLOCK_MONOTONIC, &t);
	while (t.tv_sec * 1000 + t.tv_nsec / 1000000 < end);
}

int main(void)
{
	int own_einval = 0, kid_ok = 0;
	cpu_set_t c;

	CPU_ZERO(&c);
	CPU_SET(0, &c);
	sched_setaffinity(0, sizeof(c), &c);
	for (int i = 0; i < 100; i++) {
		int l = op(PERF_COUNT_SW_TASK_CLOCK, 0, -1);
		pid_t p = fork();
		if (!p) { spin(30); pause(); _exit(0); }
		usleep(80000);
		long r = op(PERF_COUNT_SW_PAGE_FAULTS, i % 2 ? 0 : p, l);
		if (i % 2)
			own_einval += r < 0 && errno == EINVAL;
		else
			kid_ok += r >= 0;
		if (r >= 0)
			close(r);
		close(l);
		kill(p, SIGKILL);
		waitpid(p, NULL, 0);
	}
	printf("member for the parent: EINVAL %d/50 (expected 0)\n", own_einval);
	printf("member for the child: fd %d/50 (expected 0)\n", kid_ok);
	return 0;
}

Thanks,
Ding
