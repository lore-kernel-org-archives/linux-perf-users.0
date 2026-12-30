Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607159;
	b=tc7N5b6N1lU/IUqlFb4xLBGMdLn1diXoNjw7JG0A9hdbUDz2EqTxIOgLVEbg81LQ1qt+
	 rC9VzEIkjKN3vJW5y/L4JhkD6CFiGvunP+6Zn0E11TQkNU2YhQEy9DoxszKBcdBOu6m7t
	 IjvrTyNwLK+RuG73or8kbN26WnlZVI4ynLi5ZA0/o1eyPw6MV4qv1y2IpQaRMJsWn3c04
	 4JyIRqL45gw/bqfMJK6t8bjWk2m3gcyZj5QRt8uu7jURW49crt/aSWm4UECo13erv53xi
	 xtQQ7TX7OntXj2dW5tksQZZ1SSBxCAb+OBsMYCnwFUh9IkkZpNVGjini6QyIhbCrPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uciU3dnqWmASmhxEILJDXCOY52hv2yqD9/1rbOIDSWY=;
	b=HTf6K6994tXF5dmW5oFROwP99+PClAQSsK5Bz9XZhtx/ezB/x1Ztdq29YyFNCY3Q+vFY
	 fA/rCeuWlz/YoQwbIuYNrJ5+fYo65wrae7x/tVVof5h6YGwPBSf4Y58Q8ve3LTyWzNE1T
	 0Fh/6/BtKFtGHO/b1zqcUdO+/ggOa5iwaJFwrwECKHd+Vz2k08dqWElzjAEsJe3dloeyC
	 yJZ/eUMTEJL5C4mTE/7WDF05i+p+L49hMnCCNxiZNDDTBgDzOPUTfQphaL3Mc8w7f39hj
	 zXUK/84I59YW9sw+e15S9lvodtM9vA9fauUrE7Nbj8b9jX+5hW1YzKsafme65tOpB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLpp+V3C;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2443E606A335
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 05:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2443E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLpp+V3C
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso1043736a91.2
        for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 21:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798607158; x=1799211958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uciU3dnqWmASmhxEILJDXCOY52hv2yqD9/1rbOIDSWY=;
        b=nLpp+V3CVTSgU/lC73/5qDwzA/UvXpdmQwg5tRXMdr29EPdpp2eM0nUIYGAycrsj+w
         T3Unrc9gqrr2dr/4j36VWV3hA1Ut6+spjz/BJdPe2mthWQK14s+ihroDFk2kSzMTANof
         vID/5s4pcwo8OS7kVbfZogp3kwhZ2Pr1y3TVm9BnhCVGbCNGJiy0tXpMCCztrqoHR+nc
         WTrpR9bXFT/C/ccBW852xc4IOcRbxbE6adFMJAKV8qnX6Bd76xpd7bWX007jVCss5J09
         4oTmSTfs3seNE38xgdLDG+jFgC6HiilzZ/IKKT4uYnV9xdhydLZ+Xv3oEATdV0aMBDhP
         waXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607158; x=1799211958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uciU3dnqWmASmhxEILJDXCOY52hv2yqD9/1rbOIDSWY=;
        b=m8/cddTgGMc+WFHWGFMbsX4TRqirbMxlrzcukQ9/P6SscBuhrHUjx82NwvrR0/bpeK
         nuTO7oCbFjVQPKmilUfzk7PdI8U4LDRK7jxuEyuz1+gVStqy/Dj6fOEJwEYnWguKF3Yj
         sauFFFUsAp9RXMKuU/k/sl/s7gtITM+wGjDsTygik+vd/BdU5gJr0XaFfoySbQ2YH0CT
         bZoNjhQQ2BsvYkmg7sj1a7TDqCc6xFnxrh1dkmHHnLKfemJy7yn8F03AwRbS+2zWprNW
         u0ArgZYJkZgibHKlPJRSogBMSbNGmJmuFhAGekjWA+F318J7jZRngtVPyb/j95hhtrqd
         vq+g==
X-Gm-Message-State: AB4q+uFLSZuCgznN6HDUBJsY1/D84ziZaTf6Mebu4neizbCIYWpEUyJZ
	CuOmVoZD2cKuPxsuNkpqno2+iPiEuVmEOwvSIh0nhzfdtZDPQht1xhmK
X-Gm-Gg: AZFdTZfQ/2Y93xjYUfCTuO9rR5iaHS3TDn+jZEJJe7aBZPRF+U2Yp44n3554Inj6UUb
	os6LeqKRo8lLQUllj0lcQiVKL9HJ8+V6aNXJlJTe/Kyjz0M7BwUstGlHW11hZ53yzE5L9jSGJxl
	nEtQxtWg8eOtnBFzRgIqwzYxP4VH4NDLk0+7fp+4DJgzOrpThAXMVjBzSN6BEUiq5vAZOOTZOem
	kQzK+3mmZJyCNv5yJO0Dx/IPjpiRNgUMbRKwbwHKqaToQa1T0ay6YZUczjP8ogfMJgMUvq7TXLd
	SI5P6rBxSQV4JUVpxq5bEoiUZS0WdKHm70/hWKb1XMzJYDoFIJWSpNLux8A+PylVnx2JNEf+HCB
	m/06r/iEQwS0oSVj8Xe3HRsJO6xndx03Ewn+rHMN6p/Tzy5OplXlRnEgSUsXhDMg3cYwFZh06c5
	xIc1SzvjxWv6+dyrSIoNS9Kpfh42vD36Rwduv7Ada/mc7fw7cNWEvV4Pr23TVUiK6i4ULNFivMJ
	msCB9pUdN0phIeW5cYGPCquSS5wUzaCianWPjKGMg/no22Z2LRv39UOnaK25ngrKbhTL5NEaFUJ
	e4nuARf6kMHTnUrwCjW/K2XctGBwzgt2W/0OaeJjKk9QgQcfiIsp2WYEsVz1ZpeZoCleXfg=
X-Received: by 2002:a17:90b:3c0c:b0:3bb:97b9:981f with SMTP id 98e67ed59e1d1-3bbbbbd6535mr33968506a91.6.1798607158370;
        Tue, 29 Dec 2026 21:05:58 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a09a5358sm2979925a12.6.2026.12.29.21.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:05:58 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org
Subject: [BUG] perf trace-event: use-after-free on cached evsel->tp_format when trace_report() runs twice on one perf.data
Date: Wed, 30 Dec 2026 05:05:53 +0000
Message-ID: <20261230130553.215110049-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

perf script can hit a heap use-after-free while decoding samples of a
perf.data file that carries its tracing data twice: once as the
HEADER_TRACING_DATA feature section and once as an inline
PERF_RECORD_HEADER_TRACING_DATA record (the file reader dispatches type
66 in file mode too).

Since 6c07d49ef3be ("perf trace-event: Avoid double free and leak in
trace_event__cleanup()/trace_event__init()"), trace_event__init()
unconditionally calls trace_event__cleanup() first, which tep_free()s a
handle that may still be referenced: after the feature section is
parsed, perf_session__read_header() caches each tracepoint evsel's
tp_format as a struct tep_event * owned by that handle
(evlist__prepare_tracepoint_events). The inline record re-enters
trace_report(), trace_event__init() frees the old handle, and the
second evlist__prepare_tracepoint_events() call returns early per evsel
("already prepared"), so the dangling pointers survive. Decoding the
next sample then reads the freed tep_event in
event_format__fprintf() -> tep_print_event(event->tep, ...).

Reproducer
==========

A small program writes a 4200-byte perf.data: one
PERF_TYPE_TRACEPOINT evsel (config 49), a HEADER_TRACING_DATA feature
section with a hand-written ftrace blob declaring sched:sched_switch
with ID 49, a PERF_RECORD_HEADER_TRACING_DATA record carrying the same
blob, and one PERF_RECORD_SAMPLE with raw data. perf script -i on an
ASan build of tools/perf from c44104f3642d (v7.4-rc3-803) reports:

  ERROR: AddressSanitizer: heap-use-after-free ... READ of size 8
    #0 event_format__fprintf util/trace-event-parse.c:49
    #1 process_event builtin-script.c:2695
    #2 process_sample_event builtin-script.c:2912
  freed by:
    tep_free <- trace_event__cleanup util/trace-event.c:71
            <- trace_event__init util/trace-event.c:28
            <- trace_report util/trace-event-read.c:441
            <- perf_event__process_tracing_data util/header.c:5999
  previously allocated by:
    tep_parse_event <- read_event_file <- trace_report
                    <- process_tracing_data util/header.c:3049
                    <- perf_session__read_header util/header.c:5499

Two related details that shaped the reproducer, in case they deserve
attention on their own: trace_data_size (trace-event-read.c) is a
static accumulator that trace_report() never resets, so a second call
in the same process reports double the bytes and fails the size check
in perf_event__process_tracing_data(); and the file-mode reader adds
the handler's return value to header.size when advancing, which
double-counts a tracing-data record's payload in a file.


trace_event__init() can simply reuse a live handle instead of tearing
it down; the pre-6c07d49ef3be code did that implicitly (and leaked).

With this guard the same file parses cleanly and the sample prints
normally; the handle is still released exactly once by
trace_event__exit() at the end of the command (that function comes from
"perf trace-event: Free the global trace_event when a command ends",
5a3d7afdfb6c, which does not guard trace_event__init() against a live
handle and so does not cover this case). On master ec4bfec84a86
(2026-12-29) tools/perf/util/trace-event.c is identical to the tested
commit; perf script there reads the cached format through the
evsel__tp_format() accessor instead of the evsel->tp_format field, with
the same lifetime.

I can send the reproducer (a generator for the perf.data and the ASan
log) if you want it.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: 6c07d49ef3be ("perf trace-event: Avoid double free and leak in
 trace_event__cleanup()/trace_event__init()")
---
 tools/perf/util/trace-event.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/perf/util/trace-event.c b/tools/perf/util/trace-event.c
index 819542a..44779c0 100644
--- a/tools/perf/util/trace-event.c
+++ b/tools/perf/util/trace-event.c
@@ -25,6 +25,19 @@ int trace_event__init(struct trace_event *t)
 {
 	struct tep_handle *pevent;
 
+	/*
+	 * A handle may already be live here: a perf.data file can carry a
+	 * HEADER_TRACING_DATA feature section and an inline
+	 * PERF_RECORD_HEADER_TRACING_DATA record (or two such records), so
+	 * trace_report() can be entered more than once in a single run.
+	 * tep_event pointers from the existing handle are cached in
+	 * evsel->tp_format; tearing the handle down would turn them into
+	 * dangling pointers used later during sample decoding.  Reuse the
+	 * handle instead of freeing it and allocating a new one.
+	 */
+	if (t->pevent)
+		return 0;
+
 	trace_event__cleanup(t);
 
 	pevent = tep_alloc();
