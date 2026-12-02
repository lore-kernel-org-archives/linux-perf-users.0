Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234358;
	b=X6AXHtv2KUfUdHowHSC/yFxoKoFCV+EVaWyCzKqpTqTpYpNv5au9bQRtL68UYJM83C47
	 1jqF+FzEpm09xEbvmpK74JNxPdX81BbRgkASnvi5FRcUDDjyC8syu0Q5zs/d6A+0aaJTG
	 r+OjPkqjUFcgRXQqcSCucimQ4rzDZlquNwWFt783TADAZSjFFepAr+UtxUNpdMHJebBnX
	 xfomHLHMbl8ijtiw7tEvG+6TM6CodyUkt40sinEQrXwbJx1UxFRspeRSrYGH7yDJWKteP
	 iBikRe8PxniAuoS2ShpGmlzbWaO+t13/MuCIr+daExiuzVGQMdeD0MEB3H4dz+BAq+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234358;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Aq8oA8lb+TxU5lUQdvBJrTITh4sRfauyy879chjm9cQ=;
	b=QV1tj4MzTezVorSu813SVUbvPlvoxDQigeGVhzrkfUmUTxlT6Qb77rhgjcMUuial51ft
	 QTqAJgVnab1y0XlqyIQt9RuW0TwKTRBdZlSYR52wCVz4rOgBSnt4yOxFfcIxzrUTq+GsP
	 eG5N/DBU6yhx7HkLdU7YsNNGdoBOS8exFnkSeMlPPy9nTQY8bPcZGBWGshdbqcokFyPzc
	 3oPwG8UDHOX5uP5Fu+t3t3+nEbA1kMvrci0mLXQkgELHzjO2EuoYRcRJUAmW1RZTQVZ7k
	 tmOFMQ2jsI/HdIH7KN9Wr+7Ped3ZTyWmoAflhFFP3KqQ9GzJ+UaM7jvDp57J200Samg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e9lWjnzR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE003606A32C;
	Wed,  2 Dec 2026 17:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE003606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e9lWjnzR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C0F541570;
	Wed,  2 Dec 2026 09:59:13 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9BAEF3F632;
	Wed,  2 Dec 2026 09:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796234356; bh=XGOeHN90saGfIlOG1JeKXJTIZO3cBb4Moj3tWVZxXnI=;
	h=From:Date:Subject:To:Cc:From;
	b=e9lWjnzRylRkd14eUg4FaHAftEwF9zyo9bC7hUxAaYXf3jp1UxSTDyTzY7S9qrraD
	 G1KNHT9dmaVsWk1sQSgVIse75nPUTBgl0s7acVqW68MN4zLhFVQA4SgSVHK8wSkMWg
	 /n8Yovmcr3S7/A5R9p+C15oEFxCQELGHIohXwAUA=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 02 Dec 2026 17:58:51 +0000
Subject: [PATCH v3] perf/core: Fix ITRACE start suppression for inherited
 events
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-perf_core_itrace_start_fix_inherit_event-v3-1-72e96d7e1f30@arm.com>
X-B4-Tracking: v=1; b=H4sIAFpcEGsC/53NQQ6CMBCF4auQrq2BVgp15T2MaSpMZRZQMm0aD
 eHuFja61eWbTL5/YQEIIbBzsTCChAH9lIc8FKwb7PQAjn3eTJRClbqUfAZypvMEBiPZDkyIlqJ
 x+DQ4DRmLBhJMkdtWy7JvtGi1ZpmbCfLTnrre8h4wRE+vvZyq7fpHJFW84uruXAOqqa2rL5bGY
 +dHtiWS+GKF/oEVmdVSVVafFPS1+rDrur4BbUv6HTUBAAA=
X-Change-ID: 20260903-perf_core_itrace_start_fix_inherit_event-a8930d792899
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: Ingo Molnar <mingo@kernel.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sashiko AI <sashiko-bot@kernel.org>, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796234354; l=3913;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=XGOeHN90saGfIlOG1JeKXJTIZO3cBb4Moj3tWVZxXnI=;
 b=JHUdguA+0iP05wv/M25hAwpGUCL3kjSOi6VV1S9QJiaFG1OPI4Po2xa6sn2Bl3C9RkOtjKrFt
 0lRO0GC+h9nBDmKpFxKp0F3NYP0epqSNWion6btHwpDIPn2MMeKrnp5
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

ITRACE_START supplies the initial PID/TID for AUX trace decoding. For
inherited events, perf_log_itrace_start() checks the parent, but
perf_event_itrace_started() marks the child. If a child starts first,
the parent's flag stays clear and subsequent schedule-ins can emit
redundant records.

One option is to set PERF_ATTACH_ITRACE in the parent's attach_state.
The child holds its own context lock during schedule-in, so this update
could race with parent teardown and overwrite changes to other flags.
Taking the parent's lock as well would require nesting the two context
locks in a consistent order.

Use a separate bool on the event to record whether the PMU has reported
a trace start for it or any of its children. This lets subsequent
schedule-ins suppress ITRACE_START independently of event attachment.

On the tested x86-64 and arm64 builds, the bool fits in existing
padding, preserving sizeof(struct perf_event) and the offsets of all
existing members.

Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-perf-users/20260901164705.042781F000E9@smtp.kernel.org/
Fixes: 9a6694cfa239 ("perf/x86/intel/pt: Do not force sync packets on every schedule-in")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Changes in v3:
- Added a new the bool flag to avoid race condition with parent.
- Link to v2: https://lore.kernel.org/r/20260929-perf_core_itrace_start_fix_inherit_event-v2-1-9361a946ed56@arm.com

Changes in v2:
- Changed setter to fetch parent event instead (James).
- Link to v1: https://lore.kernel.org/r/20260903-perf_core_itrace_start_fix_inherit_event-v1-1-6bff7e675af5@arm.com
---
 include/linux/perf_event.h | 2 +-
 kernel/events/core.c       | 8 +++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef10ffd5938968846846433bc7f02c..aa232d3ebb7c297b69362e31e5ce6e8218ee675b 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -728,7 +728,6 @@ struct swevent_hlist {
 #define PERF_ATTACH_CHILD		0x0040
 #define PERF_ATTACH_EXCLUSIVE		0x0080
 #define PERF_ATTACH_CALLCHAIN		0x0100
-#define PERF_ATTACH_ITRACE		0x0200
 
 struct bpf_prog;
 struct perf_cgroup;
@@ -827,6 +826,7 @@ struct perf_event {
 	u16				header_size;
 	u16				id_header_size;
 	u16				read_size;
+	bool				itrace_started;
 	struct hw_perf_event		hw;
 
 	struct perf_event_context	*ctx;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e903685a8693e78762d8b165cba20..e9d24000828868dac3f99939555950ed3134d92a 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10691,7 +10691,10 @@ void perf_event_text_poke(const void *addr, const void *old_bytes,
 
 void perf_event_itrace_started(struct perf_event *event)
 {
-	WRITE_ONCE(event->attach_state, event->attach_state | PERF_ATTACH_ITRACE);
+	if (event->parent)
+		event = event->parent;
+
+	WRITE_ONCE(event->itrace_started, true);
 }
 EXPORT_SYMBOL_GPL(perf_event_itrace_started);
 
@@ -10710,7 +10713,7 @@ static void perf_log_itrace_start(struct perf_event *event)
 		event = event->parent;
 
 	if (!(event->pmu->capabilities & PERF_PMU_CAP_ITRACE) ||
-	    event->attach_state & PERF_ATTACH_ITRACE)
+	    READ_ONCE(event->itrace_started))
 		return;
 
 	rec.pid	= perf_event_pid(event, current);
@@ -14758,7 +14761,6 @@ perf_event_exit_event(struct perf_event *event,
 		 */
 		detach_flags |= DETACH_GROUP | DETACH_CHILD;
 		mutex_lock(&parent_event->child_mutex);
-		/* PERF_ATTACH_ITRACE might be set concurrently */
 		attach_state = READ_ONCE(event->attach_state);
 
 		if (attach_state & PERF_ATTACH_CHILD)

---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20260903-perf_core_itrace_start_fix_inherit_event-a8930d792899

Best regards,
-- 
Leo Yan <leo.yan@arm.com>

