Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798898456;
	b=QxylbyLPxbw75+ydAP6jzw969E09TCRrS3Oynw4siJnyHVGjpGV4pBPC8lQBv3Rk67PZ
	 /r3yI6mhv5aCYuFqtrcoOHAfN9hOlUR07A9dJabtnievxKE99WpuJRUpOHwGDWpo4yJNE
	 5fGq9KfV/iDVAu1XTdp1Yk/3P1ZGSee+bybpEDbE+X2qNfuenz7R6+MnyQxuvDnfhsnp8
	 lzfwHxmoZMXAMqbWiV2XRDDlDQLCr4ndcxP/Fmo1b9YHHI6CmyOLrwgBbxEhQyavd4Xa3
	 5bOQDkF0jQa/aEgIHhjNefEqBOOJhsLmZKkVNb/782FttipvpkLdnaxLUEnlrfY5Ziw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898456;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l0EA76xegbpQH715AM0c9gNCYxdeXGaVG1zVTPkHTVk=;
	b=LBo4artyjK04A0Uiz5hEZm99NX7C7T7UnmRNTC9HfW0WUPiBJjEm3k4KLq1yjqzfyEIr
	 3Rl5D5AIDTdl9WbVEjq6k0FKSdIY9i/H5OBYmP5rl2Gz03jaLAc/56kGLp+ix1w7vxUvg
	 dPpa+b+lbMEkCoLb7vxR/8Xa0mVvz0O8foanGGDQw/0ORSeqTrcJ5u5tErEFfHT5JBadm
	 rtcgJkLdv/pDBo30D/TNn4CvPEUwXSYKk2e/u9dSiKplZqVoSoV5UkLDZaauS5RhFEX2z
	 7dpMVo/E+WFxK+HvIoSQeOte5rKmaJd/QEHmrOvbQEyJLyu1VLRpn1MaHLpiCX6Rd8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx+bfjBF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F25606A31F;
	Sat,  2 Jan 2027 14:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx+bfjBF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798898456;
	b=pTLONUYEMi81oyge+uU3MRzebceypXffSDOiloojB8xtJfDhS2bk1heKsDntTqX22jy+
	 F/xZ9cqjqdgH7Uz2L23KlpBKANKVxFSAUDAHAozTSH7eGDePq49HNzoUxJOIxSY3W/klb
	 UVFVw78l3mmGJcq9FMkGhCWv0aGu2SGZLV/sBbzWcp0dmOBErORqQZu80/q76kezAcH8K
	 sHqBWhEvfVLrfTT/kRjO8y9yTsPvlUdSI+MKfYYzsver6fCGWoozBrS+/ehgZn//JxMU2
	 m4IB/sxdBlMre2OGGxno57Rq6EtXoV8d86nRUzWqBmgESe5nnTMljgjLu8BVtJVHYKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798898456;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l0EA76xegbpQH715AM0c9gNCYxdeXGaVG1zVTPkHTVk=;
	b=bjSOHBPQVlXboOtwsm7MA7Vsqd0YeoOPGQZiexOMjm6Ja5L6X4rQ3n3EZf5y0Cft683P
	 jyUGc3+FnvXoZ9vUmtjV6jN9tmmwzz3+A5iQbFA5jCOWjbZeokIi6N91nNWhvcHczAaVB
	 IhYjRgY7Pg9IvsfvHBic8sX8IShAvq+tSndhKjlos+Rt6GKlW+7dV/qoCdEsvqC4yOCYz
	 2YuCmfg7zMu2J5VxYchIjWaeqNT9LB1at0Qp6c3V/497WM9ePee3b1v2N7LrJ8QpmANJe
	 pSCyIQre/uDgx/fgucj/nb7t3LBYl27Eq85tCvgvodJWuRE+pXNaLMYmJfEevuFVs7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5C771F000CA;
	Sat,  2 Jan 2027 14:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898456;
	bh=l0EA76xegbpQH715AM0c9gNCYxdeXGaVG1zVTPkHTVk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Wx+bfjBF0Un40tdR8tVi162qiBYbf8W674x+KtzH9rigzuPJFpGHr03nBlVsOgG1v
	 iaQc5/rSNtj9RAcHUfjVL8GvOxKM5jAAQNG4wfV5fKYlyZ3bFiizE7PrAuv/wjy26n
	 xdd+JQiIluSUeh+VRkLNA3Lv6eoGVjMDGxPiRydbXEabNlW+0JFCHLKbA+E+5RtrOh
	 f8ggVaHXvazlTDJltnQdWsfa9r1iCiwW4eQ5ync2njtTux7hsMd9J6gP5D6VVlL8BK
	 g3EUPlVGp5HNT0uSVz/tI8e6gKisBQ6AzQdWjom1V4QAAAYE4DQq7ZYRRJF3EEbg4d
	 1e1t5L2S+6LMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 344C1595CD;
	Sat,  2 Jan 2027 14:00:55 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 22:00:49 +0800
Subject: [PATCH] perf/core: Release aux_event reference in _free_event()
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-patch-fix-perf-aux-event-refcount-leak-v1-1-27eab4f412f7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQrCMBREr1L+2g9pqgS9irhI48R+lTQkaQmU3
 t2ou3kMvLdRRhJkunQbJaySZQ4N+kNHbrLhAZZ7Y9JKG9UrzdEWN7GXyhHJs10qY0UonODdvLT
 xhn3xyaizHfRRDwbUZLHdUn+h6+3PeRmfcOVrp33/ABwPILGKAAAA
X-Change-ID: 20270102-patch-fix-perf-aux-event-refcount-leak-5709a324237e
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798898453; l=2797;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=Iyzha8Oa1Ht5FLT8PgThzaUXHjwimeGEJLHEZVBYWu4=;
 b=TglqLCozV9aakjFfnNKyRkfqH5vpPtdI+oSRSsPc/x4cAKpgXu+ssf3f2iJAjB/zZjxKWRreO
 Fen0jnXJFJiDwRpNzCOkQ/kJF8unjTDsiXR+L4hDfxQSW+wPrzdP0yz
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

In perf_event_open(), when perf_need_aux_event() is true,
perf_get_aux_event() takes a reference on group_leader and stores it in
event->aux_event. If a subsequent step before perf_install_in_context()
fails -- either exclusive_event_installable() returning false (-EBUSY)
or anon_inode_getfile() failing -- the error path unlocks ctx->mutex and
frees the event via put_event() -> _free_event().

Because perf_put_aux_event() is only called from perf_group_detach(),
an event that fails before being installed in the context never drops
its event->aux_event reference. On exclusive PMUs that support AUX
sampling or AUX pause/resume (such as Intel PT with attr.aux_sample_size
or attr.aux_pause, and ARM CoreSight ETM with attr.aux_pause), opening a
sibling on the same PMU, task, and CPU as the group leader
deterministically fails exclusive_event_installable() after
perf_get_aux_event() succeeds. This permanently leaks group_leader along
with its context, target task, PMU module reference, and
pmu->exclusive_cnt, blocking subsequent CPU-wide sessions on that PMU
until reboot.

Drop any remaining event->aux_event reference directly in _free_event()
via put_event(), matching how event->rb from perf_event_set_output() is
cleaned up on error paths. Avoid calling perf_put_aux_event() here, as
it is a perf_group_detach() helper whose non-sibling path assumes
ctx->lock and a non-NULL event->ctx (and on pre-v6.2 stable kernels
unconditionally dereferences event->ctx via __get_cpu_context()).

Fixes: ab43762ef010 ("perf: Allow normal events to output AUX data")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
Notes:
- Prepared with assistance from an AI coding assistant; the call paths,
  locking/lifetime invariants, and pre-v6.2 stable backport safety were
  reviewed manually against the source tree.
- Verified with scripts/checkpatch.pl --strict; not compiled on a Linux
  build host or runtime-tested on Intel PT or ARM CoreSight ETM
  hardware.
---
 kernel/events/core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba50a3..17baf754caa5 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5904,6 +5904,13 @@ static void _free_event(struct perf_event *event)
 		mutex_unlock(&event->mmap_mutex);
 	}
 
+	if (event->aux_event) {
+		struct perf_event *aux_event = event->aux_event;
+
+		event->aux_event = NULL;
+		put_event(aux_event);
+	}
+
 	perf_event_free_bpf_prog(event);
 	perf_free_addr_filters(event);
 

---
base-commit: 5be101d64ca8a26a1f513e2f449a9c9fdcfa6750
change-id: 20270102-patch-fix-perf-aux-event-refcount-leak-5709a324237e

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


