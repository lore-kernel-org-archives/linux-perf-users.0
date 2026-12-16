Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396401;
	b=Li2w6LzDjeLPaXNlJA1uBRWdYRnbPbIVSCV8YuikS86qr6LF5I0rfy9U/A698S3uB5zb
	 LwVDXdojv3OfZTgI6J9WJy7wR/xLx1Nds+Q3HE7UaIxLhj77bxZUbfmn72HGXBGh3muD8
	 91VP/ZRXHawpHj6BmvbC7035sgVLFqiJZYdquu+gIKU7lWKgKiDg0yt2Kzs/qscH0LnUH
	 XJvAURAmbguqImDr7redbu7buGgHxcyJH6txBBi6Bxhgiclje/KRmrqSg1yAcDtkHVzXM
	 3p0i0D9j5vFY7/lDYu+521VHtVz5Y5UkgmidXaqHlKX9BLvHoLlc4lP7SPs+nlul9vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
	b=f453nViAIxA0mmM8T8/tCjNOxbNW8/gwq/mNOxXHwcE6ogaXG2k0rKAXh4HsThJ2+ZC0
	 mWrgOYeLbs5ifLhleeNKwJnLClvbKPjBTrW57wFuqKRmLpyVMXKw93EKQ4KaAjqf/ni44
	 3nLf/CHsNuvDvmpFXDryps36puVPTWZ+F8bsmWUEUjvYAy3RLAeLfrNGzQ8i65e61IeTI
	 xlBjImLLbq7daqdL+c5C6ZgLjGU0bnxkSeAC5EohfO18W8pG7iNotnjWqKL5rGmtF4SH1
	 6AWuPixkRU2FrSoF54DZck+d8PwiXp6WvPcBek1BXf/3WflRXy36vf/qtLLPPW6fCUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZgkUGBq;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DCD606A32C
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DCD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZgkUGBq
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da564d9f2so1608865d50.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396400; x=1798001200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
        b=uZgkUGBqxqxammoqz+gjFWu5eFgNwD63EWNQpqaqnOuaPZqRtK0QW0QDmDcKnhVFCV
         ITS1VXmgj/rRvWeREYriqUmbI4uiydgOjnFNJDpGT0GkbWS/cWnL1SV+ecgR0LnYvq4g
         Q9Y11rkqRkSxNzmgNtDD2ovR8Ay94oHSPhDizuhJs13/dxB/tq/BzPoBxEtmuvywHamX
         QuCsLWJQit50OlPI1qN8dApr9QEVHcFDrJEe0cDvySx+q/Cn8w7r+evR6Q/zsxtiCpv5
         0YsG7Nji3V2FK5vMUGkkNIYq5FJ5+iCrGbAPgDkFdPnoCaHP0CEixV09eISwD1tGl+zO
         syfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396400; x=1798001200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
        b=xzO1OUKj+tINKye3ICCr9F2C0oARTsYlZ0b49wexVjVzDKgR1EWYYOEI1CIwrJJWvB
         HeJjr+qZ2FXrqZhym7Q5mL318ARHDyxeqs26kur/u75BBNvtYTzAgsw2zb509j8dgN/n
         KI6NrxhshNKeXXtG1dV1CopyWX0qChuFhEyDf7KPS9xmqd5NthrLRbKMdn/KlOiX5lMP
         vzikQXuUq4L1m9rmxEmqF5TaSsUw0da8+vSLlTHF95gc63MtlNmml7cDBoWfqixQCe9/
         6D3tGOJJKqVt783HxJEcV6r4/No+tILrqNE78AXd/PYLYqZ/Q+Q+hqEQOW0Fya+pXj2+
         rVzQ==
X-Forwarded-Encrypted: i=1; AL+hErHpAF+hSY9SY9yAT0SNqveqBK/6amv9kg8OHE5XyDmuT7wJQU3/eW21qdsaXJRnfv+VBjPU64SUJAQZkjOdY85Z@vger.kernel.org
X-Gm-Message-State: AB4q+uEuTWeHW4lzx9TkDg1Y4UwyDTDaf6Sc5WnCzqeszRQHseewF44K
	NljxPjVnRtMMVAQ/ZcEB4/pnGwBxvJcu8VE7vwMDToNIpq0TxaJqxZ1V
X-Gm-Gg: AZFdTZddsAUqcW9ol5FMCimVsUBB2JhVAQcPQMFXSTGfKi93ePYTAHGvP0otWr9Ww+Y
	Z7yP7I+yDxht75CxmWNFE6z3jfAvGsqrT29Mng15+5F+TjfCzdZ+qtrYQutPMNJZSI7+TH3VpXN
	Fdm0JJUOToCDVhMyS6FzjL4F+zVHWmHj9ZXEvVMimwOmJKqQF9Uj0XfW/uItdpY2AeSRK+TRJG4
	vT77JS+sn3Ripfpcd4SnpExgrJUz8qB1+Ve1ewvbaMbrYzA79dtxtJ1JCOzeUNYymJWGjg/I8lT
	mKcwS2ODrIufwi8lhXaDOYYjNb06peDnY+IP/52q2vPCuclqYCmQZY7em5l1zwQA24yiT0VlFN9
	4VYvsyZtGJef+8l87DaA8unns/aQ/viE7dyRDNRloXPj77HnvJ7+hlZg9rhhFYDf9KtLDLWFpZ6
	VG/3bvA3qNDTPjABf1L97UKv1aSsdW/tZ6zP8P4rXHhE9fyj6vmwy4fiL6tqeE2LvcvG+9IKVGj
	gA0PDtruOPlwA0xFIgAHNfiTSjYpkJbJrOvTB73ijhQwDlnTLPgII1oxSPxuzbmKFNFsPvgij7h
	jq9mxYoyBQAWEhl4fzek8b/rdQCbrlrKhGk7EXkLHalL2ocmSTBYmIpB/zqPRxYOGbclKZXue4Y
	5KS1PmTinP/1d/BNA7al2j+D/lt5xmot+HI6DSHDITK0N6W5FpIXJv8OuLTmeE8SK5mXSJaPMkC
	ulJDPxUGzdcw==
X-Received: by 2002:a05:690e:4004:b0:67c:1e14:4fbc with SMTP id 956f58d0204a3-680a56811d2mr531361d50.11.1797396400410;
        Tue, 15 Dec 2026 20:46:40 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa6071e2sm157184d50.14.2026.12.15.20.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:46:40 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v3 2/4] perf python: Add clockid attribute to session
Date: Wed, 16 Dec 2026 04:46:30 +0000
Message-ID: <20261216044632.519985-3-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216044632.519985-1-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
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

With perf record -k/--clockid, sample times come from the given clock
instead of the perf clock, and the clock is saved in the perf.data
header. perf.session doesn't expose it, so a script can't tell which
clock its timestamps are in.

Add a "clockid" attribute with the clockid_t from the header, or None
if the default perf clock was used.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index a206501c85d2..0fefeeb9a46e 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -501,6 +501,7 @@ class session:
         ...
     e_machine: int
     is_64_bit: bool
+    clockid: Optional[int]
     def process_events(self) -> None:
         """Process all events in the session."""
         ...
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index b37f10a6d894..4807a05661ae 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -5321,6 +5321,14 @@ static PyObject *pyrf_session__getattro(struct pyrf_session *psession, PyObject
 			return PyBool_FromLong(sizeof(void *) == 8);
 		}
 	}
+	if (!strcmp(name_str, "clockid")) {
+		/* The clockid_t of perf record -k, None for the perf clock. */
+		struct perf_env *env = perf_session__env(psession->session);
+
+		if (!env->clock.enabled)
+			Py_RETURN_NONE;
+		return PyLong_FromLong(env->clock.clockid);
+	}
 	return PyObject_GenericGetAttr((PyObject *) psession, attr_name);
 }
 
-- 
2.56.1

