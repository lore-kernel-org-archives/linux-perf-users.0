Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931617;
	b=oopU7WflNGUxxliXTK/nmpXRMZzqZo287M8Knzj+Y3RUIQNb4mq0Oqrd2G3ORbLFIiD6
	 L51YD+UAORZaUEfylIHeX32Pg/qd7PJP8jnLp2HJo3s8ex9RvsmpL+UXnTEb93/Dr6oz/
	 BPM9KLHnkxnhkQs3oG0HgTisC2n7fVfZXhzPo7i3XhpzRBZ7tzMyams2p4ct8S690SgOD
	 J6/MNrpbBboJ9X6qOulWQmqVu/uOYSKQNJaS/2qyMkE8WjrpXMT3vvpN94oq4bcSkB5ZY
	 vb0FJBaZ2/gz47QTrBzlQy7Y8T4gNO5A2DOUVev6eYux4QxgA+oom/Sv9CHTYYdolKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931617;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=MeOkT7hNkxu0e7mWgyzhbGWmE41HXRDE9kIbYNFeg/Y=;
	b=gFmKwNso60cq+OOzZGsgOnkHDld5peNb9spRPkpULw30Xa/VRcev+Kmp99yLXKCMzNpL
	 hI9pR1x6WKE67RBNG9KI3ZGpgw3cWgm9U6aKww+cDggJgbu9A1Hw2f54K2czttmmspGnq
	 eGT1QWdAOhnpWdZ9+NzS7N3sgEMDC4oOSTQ15ZxyQa5K7234cbj/k22g7LBpcSZ/E4KbH
	 kkivxBI1nlb/weMWxwWAXV1dv2tEfvycQiBYwavEz24M3+Mv0O7GIyLN3IsNWeLge72aC
	 yV5tAzIk1XTaud1bezBLXFz6+VyfdI9oyeeoNXDh91iOyIu4/auN2xpcG9OfjFaP/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=he9CoCgb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897CF606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 19:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=he9CoCgb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049541F0092B;
	Thu, 10 Dec 2026 19:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931617;
	bh=MeOkT7hNkxu0e7mWgyzhbGWmE41HXRDE9kIbYNFeg/Y=;
	h=Date:From:To:Cc:Subject;
	b=he9CoCgbAsP+XkRoGiItmlYTmjmJ7yB031SGhO1mZ+dYCaM/wQ/n4Z5d/Twwky477
	 FOBqqPqe5jhJuYAA2NFTPbcKV87xb4XRz+b1QteL1IsMKJVMGbj0YRF+SIpn3DbSem
	 gqlxbhNDEU43W0SXo2R8BAfomtKpVSGaxxtAwl0oJETDWok03OgXNejBRdx5NR+SUv
	 NDRbkAwpUFhFrNs+iEQsgRhT/Vq1dg+Tmrd/YQg/cWtV5eJNzFDTUkoZT2SoAkVnvD
	 llcTJkZ+1AWJVSPlkdoxOpp0PtuDKmD2Mi6kj3ygac9RKTSt0o0VQqwl470ib6sq5v
	 RpjpDXVaqfqeA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 8CCD4780043;
	Thu, 10 Dec 2026 14:40:16 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:40:16 -0500
X-ME-Sender: <xms:IAAba_81jlOTxA6EIqne5EXQdkAQyp5BQ2qUJr7v2Yev2arBPlL9eg>
    <xme:IAAba2jrshy3uWmZGRPd0OGyDI2FZg1Ecyd7dadvUeb0ZQhCNdKBfRSPWDbODDX6K
    V8dvswmbswHZaLJ3AjME40v7xN1vkSv_Xt-j_Mi7Xcuhv5fHQM2P6_x>
X-ME-Proxy-Cause: dmFkZTEbEz2twTaFIPk+eGZq0OHawo03i0sL26I3HYKCTyr9B3jlIlO+6S4qvWJiYeSPjG
    iahCTEew0cz7faTX3GNdOQ980Y9+8ImDc/t7UnoBVrd+odpwnXDrvvtBGwTcSnvRDTjGSD
    dpazXAnSX3U2JGEt9SsLNt3jICAvVUL2awD0xMxScpsCkDuPglRnPbpAlsdrSAbj/bXeTh
    qHnqZyFWVMrsEAw29p+wmcMEeNv53XuKQJnRzhrjaCbyKEdfrLWzTmWZrSCQOT9eKcQG0X
    eEpmuO5PJOXUNq+N63TTVvJj7XvhTmcN4hQeGFMAWEqNeaHCkZbnLRpnz1avNGtXPtK6Nu
    N/6M4UFthezrRR8LY1V/nie2+XGRgMBfpsTLOECGCM22jnniQqhgliRpp4M8TVQFqLCBFG
    n1vsxqgwCikD50QZXhea9RJ4PEByVWW4TPPbxEW+qZ9qBiQIxp1BEGyolUWjUP2pcyBfGP
    h9dfW0P72A1B+FRtXVkxYKqQ7cnP8qqHDqxDt30fESp6VlPdr0WNzd2BwvujJNUjRS1ZXl
    2RH0fe83xYEKZO7tJNrn5EkoatejsWS33vRiOU5eo/WVB3B0ewRfmbljSWIawLvGk1aGcN
    DNfSyg6OwtBGcRk+1jpkcXBiYQNpw5F+Z8xnTCIBRymc3spyaFGDO4bTSt2Q
X-ME-Proxy: <xmx:IAAba5OpIoYDHIXk1xbX8VmwnkMe281eoYH11mKbOVAy-BZbdwnzQQ>
    <xmx:IAAba_o4Zqxj_f5luESSoOLPagPPrvx5NsV5KMSxRRABRMOHjG617A>
    <xmx:IAAbaw4spljVicAzNxrYxIRXvoOO18TwYjYfY7j9EeJwh6qL28pqZA>
    <xmx:IAAba3GdvftqzvtVoy-liFZjlPT9ZQho2uqfaAxgI3xdtjhL2Ipi3Q>
    <xmx:IAAbay0XxsybHckvWbhGPzuQ6xQyQ9GTkqurX17FuR2X3rR93bcA2Oxc>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 58F5BF60088; Thu, 10 Dec 2026 14:40:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ASp_WXa1wjQw
Date: Thu, 10 Dec 2026 14:39:56 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Peter Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>
Cc: "Mark Rutland" <mark.rutland@arm.com>,
 "Alexander Shishkin" <alexander.shishkin@linux.intel.com>,
 "Jiri Olsa" <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>,
 "Adrian Hunter" <adrian.hunter@intel.com>,
 "James Clark" <james.clark@linaro.org>, "Oancea Catalin" <john3@mailbox.org>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261210193553.31788-1-mason@kernel.org>
Subject: [PATCH] perf: Always cancel clock event hrtimers in ->del()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A cpu-clock or task-clock event samples an unrelated task's registers
and stack if its group hits the sample rate limit and then changes CPUs.

If an event overflows too often in one tick, perf throttles (stops) its
group. But perf_swevent_cancel_hrtimer() skips a throttled event, so its
hrtimer stays queued unless its own handler hits the limit and stops it.

If the hrtimer expires just as the event follows its task to another
CPU, hrtimer_start() can't move it to that CPU while its handler runs:

    CPU 0                             CPU 1
    =====                             =====
    cpu_clock_event_del()
      perf_swevent_cancel_hrtimer()
        /* hrtimer stays queued */
    hrtimer expires
      perf_swevent_hrtimer() starts
                                      cpu_clock_event_add()
                                        hrtimer_start()
                                          /* hrtimer stays on CPU 0 */
      perf_swevent_hrtimer() returns
    hrtimer expires again
      perf_swevent_hrtimer()
        /* event is active on CPU 1,
           but samples CPU 0's task */

The fix used here is to always cancel the hrtimer in ->del().

Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix.  The bots can reproduce the bug at the
default perf_event_paranoid, with an unprivileged user getting samples
from a root process.

Sashiko flagged the same race in "perf/core: Throttle a group from an
irq_work", but it's already there without that patch:

https://lore.kernel.org/all/sashiko-outbox-257684@kernel.org/

 kernel/events/core.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e38ae45..cda216ccdca90 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12513,6 +12513,18 @@ static void perf_swevent_cancel_hrtimer(struct perf_event *event)
 	}
 }
 
+/*
+ * An NMI can throttle the event's group, so a throttle leaves the hrtimer
+ * queued. Cancel it when the event leaves this CPU. Otherwise, it can expire
+ * while the event starts on another CPU, and hrtimer_start() then queues it
+ * here again. Interrupts are disabled, so its handler can't be running here.
+ */
+static void perf_swevent_del_hrtimer(struct perf_event *event)
+{
+	if (is_sampling_event(event))
+		hrtimer_try_to_cancel(&event->hw.hrtimer);
+}
+
 static void perf_swevent_destroy_hrtimer(struct perf_event *event)
 {
 	hrtimer_cancel(&event->hw.hrtimer);
@@ -12584,6 +12596,7 @@ static int cpu_clock_event_add(struct perf_event *event, int flags)
 static void cpu_clock_event_del(struct perf_event *event, int flags)
 {
 	cpu_clock_event_stop(event, PERF_EF_UPDATE);
+	perf_swevent_del_hrtimer(event);
 }
 
 static void cpu_clock_event_read(struct perf_event *event)
@@ -12665,6 +12678,7 @@ static int task_clock_event_add(struct perf_event *event, int flags)
 static void task_clock_event_del(struct perf_event *event, int flags)
 {
 	task_clock_event_stop(event, PERF_EF_UPDATE);
+	perf_swevent_del_hrtimer(event);
 }
 
 static void task_clock_event_read(struct perf_event *event)

base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287
