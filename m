Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643985;
	b=LSXZ/lREmNEnbGOEeyzCElJzF2I2qmfX3QqZKoXxt/edLtPiM7TcHoNDZTopQwi+tSuQ
	 pCnElBvH74uwajfEGM60U7mo/jAShO0OwNkyWiNOHV7Ln7tPt7hJWUnoQD4sxX20akUqI
	 WSfvv1q4wx7jiiF1pLI3utN5Nkar/aIGemlkBMq+fs0RaHnQZaiFOKD1ORY5mAxVGSPvO
	 5oQQoKMugZV+krwt3MI3r4jscv+UPj/iaXZciNbhwSSUkZXNyBf4tGP6EH2HFzk+ABVUG
	 4rHXep0zki3XbgNmDeWaAuUvp5rn9/RAkpG6MmmCZeoydeAilDz0Q6tiRlGcVK5z//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643985;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=4b8cckkz9pGmieNPb/5/Z31L0ayW/j8PkpBviLHaADY=;
	b=ifxglh61DZ2zgOoP9NQQ+LwL/3YtqeRhiktbNdgkcOjsL+oWs3NjBgY7sIg0gispwPKe
	 MM5WedwX95JugEGo1k3Oq0DgScKMntULwai/fiEanC9RFVslhjl1GGZ8uUAbYhL7UHnJ+
	 SBX2zfbcU5F8IySmM0VIU2HxfsNveS5JHaslh8dagCVMbDa46lTAOMRQu+qhWECxNSGJY
	 Ly09cbUFSWJ0xrqlNtNgg8kLO8781yyKce3Pe5jz8dW+ozxWzOLML2cPVcqwnDvC8tSdT
	 NWxIi2K+Orw8+Bp4Mr7w7aGud46m08nO7G2XASDvwxYI+07FZxT4PIc3HIyRbFuhXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=c3FXi8s1;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DE52606A32D;
	Mon,  7 Dec 2026 11:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=c3FXi8s1
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EA5071476;
	Mon,  7 Dec 2026 03:46:21 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 24EE83F632;
	Mon,  7 Dec 2026 03:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796643984; bh=OF0ed2tFHviUB1pvgYQjbiEactiAIIzIEwnDSuJ0XTY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=c3FXi8s1A45YlMQQAFtkrKFWJKYjlF81IMxGDtepYEo6Di5E3j1jeBaeIjtKCtql7
	 Xv/mLoksFwfACMPSTackOCSesF/n94RQpHWOHfoySvblxhuNLw3ypBOi5FFvF9C3cW
	 65klyDRFHj1IQ9QSNQKwvSD8L4cJTf17cppwPB2Y=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 11:46:12 +0000
Subject: [PATCH v3 3/8] perf stat: Drop CPU and thread map references on
 report exit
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
Message-Id: <20261207-perf_fix_large_threads-v3-3-7d7f40389d0d@arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
In-Reply-To: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Suyash Mahar <smahar@meta.com>, 
 Amir Ayupov <aaupov@fb.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796643977; l=982;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=OF0ed2tFHviUB1pvgYQjbiEactiAIIzIEwnDSuJ0XTY=;
 b=63yXXIs4ayPOLxGhlyeJUMd5k0Ug7d6OaWZnzHCGohC0mWd9tTabYbD0bQes2VtCl8yprrmJP
 46NdKcczYZ/Ab7WfscU6/zgHvZ5KcQ5GNH5qzESE6heVeO7V2HyDABZ
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

perf_evlist__set_maps() takes references to the CPU and thread maps read
from the recording. Put both the cpu and thread maps after event
processing.

Fixes: a55e56637613 ("perf evlist: Reference count the cpu and thread maps at set_maps()")
Closes: https://sashiko.dev/#/bug/linux-b77574e3-cc57-4338-8810-73a0cfa6fff7
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 tools/perf/builtin-stat.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 1d440d66cc3eb76c3a461445042fed3d65d8d570..92892581ccdcb28f20737f94b72406432b67e316 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2419,6 +2419,8 @@ static int __cmd_report(int argc, const char **argv)
 
 	ret = perf_session__process_events(session);
 
+	perf_thread_map__put(perf_stat.threads);
+	perf_cpu_map__put(perf_stat.cpus);
 	perf_stat__exit_aggr_mode();
 	perf_session__delete(session);
 	return ret;

-- 
2.34.1

