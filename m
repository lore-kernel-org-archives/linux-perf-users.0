Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264639;
	b=pNeznzueu1QAXEVQRrF6/ZF7XkjTGQQa6l9XfLvpy5u5tudfRT/eQMxLIEOGK13hLor5
	 BxMpe59ibqfk0HL4nLXSbESd5RUeHJh+GUKp6LwBmwghufFx94HvkOPUoha3eANH1Ow8b
	 QkKPyAE4nDZpb04++aSJGtTBNaRYEmKB8C9ixM4jroUFQkbUExgFJNl3u7cDfVUC2C92V
	 s++jXEpraRQyl/YZHI2y5CHDRn/21+O5jjXwVJLyKtm+DqtB1Q23shpZXtvCNpfWVEJh/
	 5uxda1Gzxmy95yGsWSzLSVZyM4I4fGwn4SQIkCyn00cq5lofEKaYyUIoJVrk7oDLXuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264639;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NqVFJk2X709M5HjUifSlcGZhkodBke+nEbPqzUFaIV0=;
	b=ETPT0wrSrugu2H5JetVxiMatgjs0KuKbwMwKaex18nOCu673QougCw+PG07oL+A9j7O1
	 fcZVDV3HT99GFjfGRh3As/UoQrEaVVnjvaJWWszEPHCUMB7rrtkSrSLxMzmc/flWiX2uz
	 T4pzgjQmVgF9d9rzbFXBoJYwRtSnssIedj5l6Un2L4aAXzbL2lTGAoss+Ex7PE8KgDjmd
	 DTSILrrVi+RtTI++Kj4x0Uvgg+H347kT+zWSCRMLK+Yzj8TEQZCtNhatbZl6lvE4hn3yN
	 vQ8P6K7u7pNxIASX3w4YN8unxdwkcUVYTuLg25XGesvmiOgvs6vXeBTDPSUG6MVd0CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfjFJ1dd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910F4606A32C;
	Thu,  3 Dec 2026 02:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfjFJ1dd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264639;
	b=h4YTU2YUelUI7W+1rO16SacZ2bABq8Xnm8qEqjGup7bOXVA0Zt/H/gU+MIn4iW4WZ89E
	 k6dzMLuL2ltfdlYNOTt1Ecn52uHTGinsXzSM6isgYkhUqUewN8T13PDSOfr1voeDqWW2H
	 gSSSH+xy1JPfDif3vbTa6te8fpLsrvuVw2vuKDMQ1vlbfCVqka+YAVH4IK9Ew0A8omxpT
	 TMfxOnTVInPd3HU6BdeiYDr/SgO1l+882z3SR8SakZVGt0RQvG7+uoIsnz05QtMqW5ojv
	 6cUSjYM4kvaRwkTAHDsJB97MlbcycfmegkMfsZP6LfEVbZtwKO9LVcjfoHjGTvFxWxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264639;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NqVFJk2X709M5HjUifSlcGZhkodBke+nEbPqzUFaIV0=;
	b=fNF1JsD9ElC2Dv63Dp37reQYn/vL/TtTT+Wcc7/PgJOyTXiwWWl6+TJUmU09KzlVZLxy
	 wgAfJDaR+E+6kJg95AIlrRJwPSWwkmhhsmFeVUhEDu88B5vy2sbZvtn8c6WFKZMgpgGFB
	 hOJ8ohDNx9SnF2jC0Jc2lNcQb9DO2+s3L1PSt5+MWqEdchOLhx4pwhnsylUPgA7LwLHOz
	 p31AJ+SYgBP8VQBztKOl/V8YnITZ2bQtG+TTDqU+rcaZYPdKP+g6SNqzGuVFY5ZrMEmhQ
	 zCOdiPZAdpMsRa+DIPZ2dZ9U/ySeMN+ZMSlgpfuwNpH22NccgNM9iNBhy+sd2uXkHhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA18E1F00893;
	Thu,  3 Dec 2026 02:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264639;
	bh=NqVFJk2X709M5HjUifSlcGZhkodBke+nEbPqzUFaIV0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FfjFJ1ddigjT3kuVo2QEKqb7iHg+f/W2lGEqr/wrpd6zV3dbsK2IsHPAFyikxSBI7
	 JW+2JOq6pT691LAfgbEapkrLTwUuLzXiMdkOtni+qlq0c+Fn4fsKQuALCGz/JnCDQ4
	 Ih/pFt6ATyNDshdtm5jZCUAZjm1H/0fFfrgjmkkVNT4LzU9KoxzwaybyyaGJx7Ee6S
	 jxrIJyFZfVHE++tVuB15PfTL8iV9aDVjGkjhX9RoApHh8jeNVJCf1XeK4ArQJ/QJOX
	 W3YQ2+M2tdSXt24LJGqXKmqkQIa2zXNg4jv8U7wMFuR3p+ttjEv3mKmgqwcWdxmwml
	 vQqku0aBkSqtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A3604F728;
	Thu,  3 Dec 2026 02:23:58 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 02 Dec 2026 20:23:59 -0600
Subject: [PATCH] perf annotate: Return an error for --gtk with
 --show-nr-samples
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
Message-Id: <20261202-kbug-l1942-v1-1-67b010d660ea@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAL7SEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbnVSarptjaGlipGtmYmyebGySYmlkYaQE1FBQlJqWWQE2LDoWwi8
 uTcpKTS4BmaBUWwsAQCmtaW4AAAA=
X-Change-ID: 20261202-kbug-l1942-6437c34d9282
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264638; l=1700;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=uuDV7+AADJN0fxVvmtZuEJXn72o/GjPXOIOVDTEoA2M=;
 b=pGYgBuc+kh7xLUdszIU9TkVDvE+AzI60gHSTVqnBbAafOm43FH7lMYtHyQM6tCO5zf9KEf4nw
 gy3g5FdJAvXCtHcNg2wLcibxxF6t3APnkhCkKgdppZkS8TVgjARmKCe
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

cmd_annotate() rejects --show-nr-samples in --gtk mode by printing an
error and returning ret. At that point ret holds the successful result
of hists__init() and is not updated again, so it is 0 and perf annotate
exits with status 0 without doing anything.

Return -EINVAL instead, as the other option checks in the function do,
so the failure is visible to callers.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 1ac39372e06f ("perf annotate stdio: Support --show-nr-samples option")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Tested on x86_64 with perf built with GTK4=1, before and after this
patch: "perf annotate --gtk --show-nr-samples" prints the error and
exits with status 0 before, and with status 234 (-EINVAL) after.

Testing:
- checkpatch.pl --strict: no errors or warnings.
---
 tools/perf/builtin-annotate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/builtin-annotate.c b/tools/perf/builtin-annotate.c
index 65846110c309..f3041479a528 100644
--- a/tools/perf/builtin-annotate.c
+++ b/tools/perf/builtin-annotate.c
@@ -839,7 +839,7 @@ int cmd_annotate(int argc, const char **argv)
 #ifdef HAVE_GTK4_SUPPORT
 	if (symbol_conf.show_nr_samples && annotate.use_gtk) {
 		pr_err("--show-nr-samples is not available in --gtk mode at this time\n");
-		return ret;
+		return -EINVAL;
 	}
 #endif
 

---
base-commit: 316fdb2d4ed172316923794f91dc9cd2b44bebfd
change-id: 20261202-kbug-l1942-6437c34d9282

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


