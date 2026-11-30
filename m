Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043369;
	b=DB6xTLeBUvs6Iu6GQ0CADLwoeLbPuT3WnJLNV+v0OjWes2vPPsaancgLsqckRec4r2UB
	 F4F5jDnFEwW5KNY8C5ozkiXOl1qrK1jLy6L8tM+O4fvbPbYjqnnS+sJCZgbx2TU61o4Sy
	 tJMAsa7lQGfPSDj5nFvUWzOonfNCeqoQv5wMiCSYYDNNedakrsaBea50Up5Us35wAXSN1
	 8sDF0V1BzJhKqD6a+nOv7fMUt0ySfLV2A4/43brIQiFtq9j1xdGSgcFBlpI+emq0kNooJ
	 DNBteT+aTxci8TZHuXMa2zvO16nn0OcbJlXJt2TeuKlJ6qWPMiRMTT4rDkBralKdK4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
	b=u5MYHhefxAWh0yRhpVlQtluANwBx5yOsZ9/iQIZCZBRb6fU4Kn5J15bsCY5fiPlVwI87
	 bZ7V8p7wL+aU6s6qBVRSK0JpdivJEMva/3VgRkhZk0uKfxTeSO8ZV9M9r4Phw8ClhuZrA
	 Q3+LI289FAw7KC9bycYJIcElqRW3UtbEpf4G1xEx7UPKEou2b22ib7Ih9/ShRQOAzx6wS
	 QGsBGyz1P5m0wBtrVzS713zK0CSMIcu1HYPClE+XopraUSng28MsovGLIlcqDLGE7Rnn2
	 N1gYb2u38omc4jrOJOF1QZuuoyvkcFc4dhGcwj7pVasonxyqARcbywsMOESKlJtO2LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j5Ycmv+M;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C25606A6A4
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C25606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j5Ycmv+M
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so133017735e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043367; x=1796648167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
        b=j5Ycmv+MkHg8qlZFPfe3+mp7DoKfW5XbK9ODWlSyhLgwq6fj0ApwPBlqaZDPimAA1y
         7zIveulWenPat4XMvIzwarK4gH3ZsoSmKNlot+d7TPXTJmsETwDFG9nRk1wbysPd229n
         zyIw/Q33WkAC9vxKEiFKDy0ZrCfJA/N9JTqgTPHxTXM6neQDBz7Ux1rx9EJUG63x1sq8
         pCUS9kkdjbZanKS4i7AxVHTmCHgzEScAqGny2MBjadhTfXI3awOlEgnMib0GYQwuI/el
         s26XQG9aeyetX//+4RodZfPIiYrpO9z17tXS/eOLpfb6NXLUS7JvQoECzlzMrzSawJ8i
         8Fmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043367; x=1796648167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
        b=lQJxJwneZmgCAhz4LZ1PgN1kVaEq11svwSjOtbuZC/YQwVp58Crq44HpiwbUybqTnr
         rfyVwpK7yweZ47VG0v6z7G5UGnvxo3E2fWZgqp/osCismC2o8ecCRQuQfGpraPyyO70r
         APuCV2C2uWKm/4/eC+0LdK0pmwHnBsW17xm+nG6Lpj2TlB6v2KyTHo/M57uuxI0UiQnv
         yp2+bYcgKiClO/Z6FzWAeK1xIPGTGxDI2CeSW6JbDO7KgIFRY82wscV551ufCoKJswXj
         jnB0LhliuYHxhPtOv+mHUx1SU+fkJ0JKnYYEGoQdnev34JT/hjrsq2z8+CHE47jR9cXK
         JRiw==
X-Forwarded-Encrypted: i=1; AL+hErEjbs33I4pdjD+VBZqdelOccofKPx5nKf7ptvNkdJ6RhF25EWOSVssRyaQa0fRQvave3Kt5D3vK/uObnT/cIMdx@vger.kernel.org
X-Gm-Message-State: APuU4Z9na6mp/xW24eE6hfEsCqmZj6QtDDEnp9YeI5zXh2fCwBFRJkdx
	FY7A8P9uDDSMNxmqbh9+Ib9r40w+ybD02awZu6ptBW/5O2cZ5zdSldOmv2C46XXbu6A=
X-Gm-Gg: AZFdTZccfpfk9C+qMzY8Z91I0zSQsCEarCItBzfNtbtn9+UaUp0WRhI9RJw4Xe/4Rhq
	tI3S0n6cWkUbyKyJB2sp/Bj6G5B1/CtIZlG7+PO6wjVkqWRkTc0Sej3Wmd0M68N1nO9q4PmNxNO
	+led13PHhn+AcsSmTi1+/3k4r7IHGICYvC7VouZRqIKdd67lI2KquKyNf13kX1RDsV1u2EFZ0Et
	qLfVKcOVM6uBzJH2CGBpoh4DJdXvQuk1+zqQQpkNZLd6NI6BEiGtjviI40CidDM0b5oJuIEWORQ
	FeXpKILwwXDxXXNABd/+ujjwGeMxuhIYQQV6oiDOOSXPqBJ2jyyfM2ZkbRY1YicppzjYmA1hzFF
	80fp+kUODOdztuCyaZ4ISzTN0ySKEr4wDSxn3K2v7zEpVvV82Y1Ovt7fZUe8xDzthp5jz0tEf7c
	L4akEthrIETdkAj87MytmYFd0uHfMVXzonx7DuVLG81rBFKyJctesottxjxDnxHMUGGE09+dOsK
	LCvNa8xrwP8b55SM5sFyTAjR0QfA2N5BjajbHy5aQk5WkkyxI8bLmwKXOZNza33BiqtKNA0TyZr
	DcLgB4YG1uiu086YlV3J1+4ZVBsK/M0laSHxSNO9zQObq+t5PhtiOA==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr663310335e9.10.1796043367577;
        Mon, 30 Nov 2026 04:56:07 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:07 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:19 +0000
Subject: [PATCH v5 07/19] perf python: Expose sample instruction length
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-7-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Expose perf_sample::insn_len as a read-only insn_len attribute.

Trace decoders supply instruction lengths on synthesized samples to
indicate whether an instruction was executed or not during a call or
exception. Let scripts read this value directly.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 087da00728fd..525d34ed08dc 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -215,6 +215,7 @@ class sample_event(_sample_members):
     sample_data_src: int
     sample_insn_count: int
     sample_cyc_count: int
+    insn_len: int
     type: int
     raw_buf: bytes
     dso: Optional[str]
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 18dfe21104f4..abb34776bb83 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -1378,6 +1378,7 @@ static PyGetSetDef pyrf_sample_event__getset[] = {
 	sample_member_def(sample_data_src, data_src, T_ULONGLONG, "event data source"),
 	sample_member_def(sample_insn_count, insn_cnt, T_ULONGLONG, "event instruction count"),
 	sample_member_def(sample_cyc_count, cyc_cnt, T_ULONGLONG, "event cycle count"),
+	sample_member_def(insn_len, insn_len, T_USHORT, "event instruction length"),
 	sample_member_def(flags, flags, T_UINT, "event flags"),
 	member_def(perf_event_header, type, T_UINT, "event type"),
 	{

-- 
2.43.0

