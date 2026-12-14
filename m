Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260539;
	b=BMyELBJSZ/BTKwcd8+9H0z1Zk1Mxp+IXECJYANcrWoSNFRLOFysl4r+DV2JZly3R8q82
	 JRwD+lNNkK8wJz4sLaFOBUk6JUrfieENXtrUfu+MZT6riaiGqyzqjbEVmeT0nMHyG8xLQ
	 O2+KKlUYJI3kTDvACkSiEInF5RDtCtD4KpFyBQCp7gc9NLZ+f05xetKW/qn3CY7GEt4mw
	 DXeefxMs0FK73TmlAUtMuN7u6x9mj91OCpFLmdTyoeXiMXrTVvZ+lmgFFnxQ75WOZUIpG
	 ScSpKSK2nC52un+PuRAl4TS44FE0T36sRyTC9jIrevNHKKh4W1PutD3+xV28b/Wn8JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=hCxmkc3W2h8aLoFkYwpIAGQnwiOyj3wPA8/lLfx35zU=;
	b=yRWDSSbxXn/fDtmBKOt+DWjRt62MtmCWNCgke4b0pEaV5+LE7VSTd8wVxCozYrbL36VG
	 r90uGWlt9zY0ca0dwk8CHYsRZSM5cL89BqQxqpwINXkgnOAVKwIcnV2KyBImHtz7Iin3A
	 Fg9eFz3+sINLoZHN83o29n7m2u9hKsWHYTZIcgJzCgAwDF/e819afBnwhenxoh6Jjtq6r
	 1VgyNo98G3K4FEQdtLkJQtiTJgw+hjhmDcSSsGS94jbliMlyG9Y4KD5gewDNrqz+DI23E
	 QHf6TeojzoLR0mD+eMDT+8zo+UI74vxW7crlvcxwcFDdiJYPXrbFQUcjMOTkW400jMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="My8/RspW";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC14D60A382F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC14D60A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=My8/RspW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so9807825e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260537; x=1797865337; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCxmkc3W2h8aLoFkYwpIAGQnwiOyj3wPA8/lLfx35zU=;
        b=My8/RspWzHR0Gg/VYdFHmRgg4j0u1eilHAGEIi+eGTSHgRoGyC7Zo1HZnOISksAA/B
         pKi/vkLjKXBzP4Ttz3P70Z87dxGIhaQJqNjHk2jkU3qL3g/PHq1fkzbEGVrxEVIX/W6o
         WywwN/3/ezjaN+La8kzSvidHmm1wi8fhtxR0vpBS//H91tMPDKWTyUWcwypL1H9iaoNS
         5T17Djs1eMS17+3A/3M0OWSF7idR4XZgpb/F5pyyOycJsEvbhO10cW/m/eIlXsQdFqKh
         J7fH+kDwqpN0hhgSn3FBoDlV0pqfGWhd6tv9h5nGL3SsJPR8gbmn2tgw+NSpujatR5Cv
         NTmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260537; x=1797865337;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hCxmkc3W2h8aLoFkYwpIAGQnwiOyj3wPA8/lLfx35zU=;
        b=zwb5T+Z6SL2caXvXzBr11vBwl5KXnRTQ62AQxnfrOLrrZjdy+cl8V11IZ9kTQR01Uh
         fIWNphcS/6yWooLi33wntZe7wVmI+HrtaRAzaxA9+SnhjiodR3WdB237ddlN/ifDcX8e
         Gsu8EAS3Xs3gB4NaaCh3+bbBoHv8o7pcu3ozUaYN6UrPxixpSx6Ka7GClr4X93fPI+2o
         TV1z/4Y0mCDFFNbUDY+phtyl2J7rMfpZns1RxbZmsIbPVabM/3KFi7w1qb8a9u/mxupu
         8cRDrydMvebn3NRYZO80mejk/GLAT9mh4VM1KdLNNBUwwRECCvfG1K/QREjBdKbPsGAj
         4aNA==
X-Gm-Message-State: APuU4Z9dF+THg3TG4jwQkqiywE/IOITf8fWUSipHRq6okkgR84E4izUj
	Ph0jUL9rH9mJDhtukL9qAnv+2N8FRl7HCBsnD9IRbOWYBPCcCUwCu3Va/BlzZ5ePZmvHVRRQwqA
	S3YHO
X-Gm-Gg: AZFdTZcfIznXHdKwTkhGJb1XLBoTbUHMq6snFrKBqnDdklAoCMgqPgmBRHjy1/LgxLX
	iMCELdHsetSBPuFdT8z4XpdcifIm7Y/rY8uRcKfasGce1/IQfEPzxvhH5cz2ga5uLZQ9B9tyOkP
	8AgH3m8+Tkh6zCxzG/4jzHWSTSnIUwsw+1uKiacsluNMYBfbrmwxSHOBzCfECwtkp48BfUAvbQS
	4RmgKsAd/AlnUt+GXqzFJH8mn04nbAMVpXaoY93p/0834tEXWsMtf3PqW9GnDZABs0mac9C1WfX
	xJvlHgoscnmCTEt6Ab+FzqFY7svQwORZUFRDXfu88Eo1Dn7s6dfHlD3GqYL0ZoSQF3Yc0x06Go2
	K2AzSSmD928Fwh8MmrhPwSXt3bck9EaD9QvgOg1sJQ/iEeO7cBVg8oa9Xgdtnk06uWvwGVKLswF
	XT6BjRTLItlTZqPvB//BZHa6KCQi9np6TDN4RnMY0qxq8RvBhMB/9RDSuxgf8fDoEtz0xo4os3G
	7p2nW2AI3Y5UxOp0jeMoSyxzzzMQEbNHKgkAeQ35555QpLKBdsGFdwxJHbc1P0DVEGHAgsZM0hI
	D2Up3qbla6ZUJKgS+p4XYbXDZsgQhNCF
X-Received: by 2002:a05:600c:a108:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bc38f27146mr85981795e9.3.1797260537363;
        Mon, 14 Dec 2026 07:02:17 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:16 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:18 +0000
Subject: [PATCH v3 13/36] perf cs-etm: Track sched out events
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
Message-Id: <20261214-james-coresight-jit-v3-13-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

The sched in event might be dropped due to a full ringbuffer, so the
sched out event is still useful information if that thread is going to
be seen again. Call machine__findnew_thread() unconditionally as it's
harmless to do it twice for the same thread.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 016629325b3f..a604b1a5d3ab 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3008,6 +3008,9 @@ static int cs_etm__associate_tid(struct cs_etm_auxtrace *etm, pid_t pid,
 {
 	struct thread *th;
 
+	if (tid == -1)
+		return 0;
+
 	/*
 	 * TIDs share their maps with their PID, but the association between the
 	 * two is only tracked by Perf on COMM, FORK and SAMPLE records.
@@ -3037,16 +3040,6 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 					   union perf_event *event)
 {
-	bool out = event->header.misc & PERF_RECORD_MISC_SWITCH_OUT;
-
-	/*
-	 * SWITCH_IN events carry the next process to be switched out while
-	 * SWITCH_OUT events carry the process to be switched in.  As such
-	 * we don't care about IN events.
-	 */
-	if (!out)
-		return 0;
-
 	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
 }

-- 
2.43.0

