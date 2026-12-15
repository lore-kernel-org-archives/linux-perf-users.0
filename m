Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797372196;
	b=khfgyElyXkDxl7HxXteZpRPFt7pvCU86HPsgq03yd4Y5PwEYEWCJtHM06rzGthV/EXC0
	 wuIe8fxOWo0uzdbOINKlqGkz5uW0063hvIut9DhLVj5ip1CpL+zrOphHXVXN2n6EDq5/w
	 7hF0KdhDk4tTeozFgSr9nJiuQiRKRRFvE/s9Ee2IrVUITkRjJuuiHJfjwV2bu9DFnTP9q
	 Rjyw8E8JOBDT6dtkndExQTymgFSVdM5UA72SfKq93x9KoIqoO+VzoM6O6+8M3CEjN/cHJ
	 nrFS7lLOYVDTck3qs8J5gJIBz+9WUlISkFS8cWfU1NXwWTHdauhF8Ylml6D7vPJ8g+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372196;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UqSQZ87FNkS7SAok78pdwYjfc1TB0YF/bsbqMjHh078=;
	b=roa71URHJD1DeBggsKgw5Dmimuw3IcuKgOiI1ZxhtYePL/mFJsoAz7v+IERwu1yOQDZP
	 jEio9qZzyJijvj28IzHye/MHR4gRzY7u2xuABBqWIJ49H1WLu0KFYRxW/esD7zS1DL8jt
	 k5h6EhJjH2VXtKV7KaJRDdpZJ0kFZcYugm/x8tFuJsXFzMqk7RpTel6WdFVyOGZlQqyde
	 QIVIzxtui5GbVBltHc6yepHJldySPlm9rUX77WtCkvhy2Exsaqbp2aLJBfhMOclqgCJPe
	 SYXYi2YC46/TXALC8J55QwCruOTVwtYtPlGXfr2OUVdb/0SHFZ/7a+do9vGgeUFklUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=og6U16MH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E450A606A31D;
	Tue, 15 Dec 2026 22:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=og6U16MH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797372195;
	b=mD+t6eXXC/xfEPEn0AAtRgn2NllEPsrMH+23WWWnaVIyo2iDPy7jqjGkEb2yriD0E+hE
	 f3RZLXYvvvbQSZmxx7YX56K3uJtiJ/9ScDQcbAXpARJsrrnZ+jvpNKgn9fLKRfKbv+69V
	 YyquoZulqIdHoVouad3tG0SdLpObSXhOxJA8+42GEs/TdswLvvG1XAFvXTTYiYP4/IVj4
	 aAOJ4BebRod+qjjtZp876pxYUsTTbMnKucxAIIK9KqQBwu9Dh2NyEHAtLMYuksFqx79Yu
	 H6/rfV1NpQ0I+KqKeciSD6dngh8CUsqsDw6KIp/VqBnzeWGhmhs4IoTIk1SSTuU13/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797372195;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UqSQZ87FNkS7SAok78pdwYjfc1TB0YF/bsbqMjHh078=;
	b=fZ0hIC+u0S0fwrtDNjArehRJdBrwqZgb3fMeUzCcwipZG9lCfLk+4fUfb1ZaZHUU9zIy
	 MvYdIGp810G6EuivlUaudiiMsjHKeOVD+ng8rYYqpwS4qlHKGZtKJRBp3j171baJ8Mico
	 W85ibtCgLycckTvRdNqANuXw/0kFeP6HunH7uEhEFKBxvRLDwP/II6lrjGhpgEKAjba/t
	 4GtqdbOp/TbEdLCsph/07FFh1GOESoPRHYJmo/K/tTzef1mX9KSl2vQrehsPysRjJOJdB
	 SwylQxlyhHoF+RTePkhuRwS4is760KMPsrNN0fZWfDIBukcrQu0E9Th4HiV3BBX7oyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BB661F00936;
	Tue, 15 Dec 2026 22:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372195;
	bh=UqSQZ87FNkS7SAok78pdwYjfc1TB0YF/bsbqMjHh078=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=og6U16MHEwIHm3OXgYi8c4KSQmM+b8TcyB7qOjU3Zx7e/10tcxjx2h3REPaFcWfiV
	 P9RUA2QfG5K3YSi6YMhgqUuhaWMSgAoapEgfbGnULsjusqdq0aqFmzSiLAY/Kn433r
	 g0w874qlCTHg6eRM/lDIrOR+sSVOWXCJMQ4WuIs1HGDFRrs0BANKErtclk+HzgMQs3
	 5dwOxjCuEDbj10M64rGPIKiaobFIFuT7xga7AQOl2FhMpPMMx5VVzq4qm+6vsa9qsb
	 EjKPNofWVUOrChrXrYc81DrDHP2l8wMBBl9Z5Fsd5kpAsqh3FI0f7u2MmYvP9LHZ4g
	 rDLN6Y1XKA0JQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BFC0F54371;
	Tue, 15 Dec 2026 22:03:14 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 16:03:15 -0600
Subject: [PATCH] perf intel-pt: Fix off-by-one in AUX output hardware ID
 check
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
Message-Id: <20261215-kbug-l2919-v1-1-c63aca5a7614@gmail.com>
X-B4-Tracking: v=1; b=H4sIACK5IWsC/yXMTQ5AMBBA4avIrDXp1F+4ilhUDQZBWkQi7q5Yf
 ov3LnBkmRwUwQWWDna8zB4YBmB6PXckuPEGJVWKChMx1nsnJpVjLpCMNjJrEhnF4IPVUsvnNyu
 r326vBzLbe4D7fgB08CVBbgAAAA==
X-Change-ID: 20261215-kbug-l2919-1ecac07d5034
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 James Clark <james.clark@linaro.org>, Andi Kleen <ak@linux.intel.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797372194; l=1670;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=oLfQl/puu1QcZW75taVF42jSEpxNrmqJTVf2DI9yRjs=;
 b=J0y+11njjwZ+J4m05+Eyoc6g290puaX4/XhWTSEJoM3fUvCGhPha228pLaY8sM5JFoc2F9Wx7
 L6qDN6EmreoB8Q5n1TFzWWfBwGusaydfdSyl9CllgR8t+aEUR32ppcQ
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

intel_pt_process_aux_output_hw_id() rejects only hw_id values greater
than INTEL_PT_MAX_PEBS, but ptq->pebs[] has INTEL_PT_MAX_PEBS entries.
A PERF_RECORD_AUX_OUTPUT_HW_ID record with hw_id equal to
INTEL_PT_MAX_PEBS writes past the end of the heap-allocated
intel_pt_queue. Reject it too.

Found by a static analysis tool.

Fixes: dedcc0ea6ddc ("perf intel-pt: Add support for PERF_RECORD_AUX_OUTPUT_HW_ID")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
Compiled tools/perf/util/intel-pt.o with the perf build system.
Not run against a crafted perf.data file.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- checkpatch.pl --strict: no errors or warnings.
---
 tools/perf/util/intel-pt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 9b7d315ca391..7a51ab1c08a7 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -3661,7 +3661,7 @@ static int intel_pt_process_aux_output_hw_id(struct intel_pt *pt,
 
 	queue = auxtrace_queues__sample_queue(&pt->queues, sample, pt->session);
 	evsel = evlist__id2evsel_strict(pt->session->evlist, sample->id);
-	if (!queue || !queue->priv || !evsel || hw_id > INTEL_PT_MAX_PEBS) {
+	if (!queue || !queue->priv || !evsel || hw_id >= INTEL_PT_MAX_PEBS) {
 		pr_err("Bad AUX output hardware ID\n");
 		return -EINVAL;
 	}

---
base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
change-id: 20261215-kbug-l2919-1ecac07d5034

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


