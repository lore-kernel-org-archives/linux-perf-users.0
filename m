Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213800;
	b=HHmplm2rbAQzHzKH6jDfXpadp3EbfLhjgZijGBXURwnYiaCDNdrAYXGU2Vn9zyZz+KoS
	 b6WzY3Kk7NyeFRQ7YhPTpDGcP9Y1nWDFaZ9xYHGkra/5MENgySom14mg2YkshXisaycZc
	 oFumUjMX/z9kI/6PubhyfQgQZzMGwHEbI+kmXpkMHpEDpCy0p/j0g7lD7Wy05WIftwGyb
	 WnCzPzP2hTlWI/b2myc60RlqoCQH41Uhh7juQMAnUZuX2zopUr8ccIghBU2nqNjqr55wc
	 4B2NYlay2ji9SD8DlsmDWPia9SrWMlpJKst5gLdDoxDjktAESFuhZmVOfQfFttfmC+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213800;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=2gmkW+yC6fQma0+SwUxi2G+Z6PuoZ5a3p9LT6sbghDk=;
	b=tDdDO+dDxyTuYw3vnLob1vIzb7JtKD2FVRPVqbOWGbwl+n3uKBInMj1ubyUMvFury+BR
	 Uc7w44b5efuNUMryj5GFftXnJRBe1DuDOIsHjIj4yl4XbWK1Q1SSa5qJXuBqrk8Fr6HDo
	 JRMZtPs1vgiJ9JdqoXoSXsPPGL1Mex5LnSrzL8mxZAozLG4LK13epwjqj1Ws6/BxK6W8e
	 SDOzFt5tMHAUzNmz5NG8AXEJDhrUlitdyHowY0/hgyKatKccHYcfrkbgfjALu41bGR1ms
	 voemkGA31u9RGs1kYt08rFzMNZR92hNEAGPIaemBylmDCADHTxYflkIrBkXbW0ZFMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rg9yI8kW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7311606A68C
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7311606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rg9yI8kW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796213797;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2gmkW+yC6fQma0+SwUxi2G+Z6PuoZ5a3p9LT6sbghDk=;
	b=Rg9yI8kWZf4dKm6LkJvifCLmPlvDNzkp8S8SEmWkYLN10dpN6qV5XFkVH7DVW9Uze+c7zp
	HXOsE/esQFKGuwqiPo4n2cCLuAFRu3yI6y/bFoNfHGmQXdRZInTwfz7kCAlzZvHwtKWp58
	VY0d44AYmdp+QCceHadb9biEMRqMhAY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-6-wkEINobBP3Wt7RdQ3utQFQ-1; Wed, 2
 Dec 2026 12:16:31 +0000
X-MC-Unique: wkEINobBP3Wt7RdQ3utQFQ-1
X-Mimecast-MFC-AGG-ID: wkEINobBP3Wt7RdQ3utQFQ_1796213789
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A4C81192E273;
	Wed,  2 Dec 2026 12:16:29 +0000 (UTC)
Received: from mpazur-thinkpadt14gen6.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9FF35180157B;
	Wed,  2 Dec 2026 12:16:27 +0000 (UTC)
From: Marek Pazur <mpazur@redhat.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Howard Chu <howardchu95@gmail.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] perf test trace_btf_general: Use %s format specifier when printing test output
Date: Wed,  2 Dec 2026 13:16:21 +0100
Message-ID: <20261202121622.30071-2-mpazur@redhat.com>
In-Reply-To: <20261202121622.30071-1-mpazur@redhat.com>
References: <20261202121622.30071-1-mpazur@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

The shell tests insert the captured perf trace output directly into
the printf format string as follows:

  printf "Buffer augmentation test failed, output: \n$output\n"

As a result, printf interprets any possible escape sequences
and conversion specifications within the payload. Because perf trace
prints non-printable characters in decimal while printf parses
backslash escapes as octal, a newline character printed by perf
as "\10" (decimal 10) is interpreted by printf as a backspace
(octal 10), corrupting the failure message:

Buffer augmentation test failed, output:
  buffer content
  echo/129407 write(1, buffer conten, 15, 0) = 15

instead of:

  echo/129407 write(1, buffer content\10, 15, 0) = 15

Pass the output as an argument to a "%s" conversion specifier instead
across all failure messages in the test.

Signed-off-by: Marek Pazur <mpazur@redhat.com>
---
 tools/perf/tests/shell/trace_btf_general.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/trace_btf_general.sh b/tools/perf/tests/shell/trace_btf_general.sh
index d1fa7c846478..0941459a7137 100755
--- a/tools/perf/tests/shell/trace_btf_general.sh
+++ b/tools/perf/tests/shell/trace_btf_general.sh
@@ -22,42 +22,42 @@ check_vmlinux() {
     return 2
   fi
   return 0
 }
 
 trace_test_string() {
   echo "Testing perf trace's string augmentation"
   output="$(perf trace --sort-events -e renameat* -- mv ${file1} ${file2} 2>&1)"
   if ! echo "$output" | grep -q -E "^mv/[0-9]+ renameat(2)?\(.*, \"${file1}\", .*, \"${file2}\", .*\) += +[0-9]+$"
   then
-    printf "String augmentation test failed, output:\n$output\n"
+    printf "String augmentation test failed, output:\n%s\n" "$output"
     err=1
   fi
 }
 
 trace_test_buffer() {
   echo "Testing perf trace's buffer augmentation"
   # echo will insert a newline (\10) at the end of the buffer
   output="$(perf trace --sort-events -e write -- echo "${buffer}" 2>&1)"
   if ! echo "$output" | grep -q -E "^echo/[0-9]+ write\([0-9]+, ${buffer}.*, [0-9]+\) += +[0-9]+$"
   then
-    printf "Buffer augmentation test failed, output:\n$output\n"
+    printf "Buffer augmentation test failed, output:\n%s\n" "$output"
     err=1
   fi
 }
 
 trace_test_struct_btf() {
   echo "Testing perf trace's struct augmentation"
   output="$(perf trace --sort-events -e clock_nanosleep --force-btf -- sleep 1 2>&1)"
   if ! echo "$output" | grep -q -E "^sleep/[0-9]+ clock_nanosleep\(0, 0, \{1,.*\}, 0x[0-9a-f]+\) += +[0-9]+$"
   then
-	printf "BTF struct augmentation test failed, output:\n$output\n"
+	printf "BTF struct augmentation test failed, output:\n%s\n" "$output"
     err=1
   fi
 }
 
 cleanup() {
   rm -rf ${file1} ${file2} ${perf_config_tmp}
 }
 
 trap_cleanup() {
   echo "Unexpected signal in ${FUNCNAME[1]}"
-- 
2.55.0

