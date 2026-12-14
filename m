Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260542;
	b=rV7bSj+cY19G5UGVaOTR92UmIY3ZfKdl8FbGa24PMODrJLR1ikeU9MYiguN3OeGnBxqW
	 jNwpB/PXxwxWPxeKzqfTT6KDLUibH6+tlIgL4hfm4TFh/k0jp/tUvC6ArBZtvAUHxJwSk
	 Xi5zB4zh4eDbiJoBoTRLubEFMIdyRgfItFVi84lQkq07McMEz7r+SUcKFyq/PXP+To+4d
	 DNFuLOdO5uoA0v9h8diifnMuxxJQAABIQ8OkWQyaCt7C1yr0vOBX7OQhJ/Tuu5O+relH/
	 +ZVQT+sKnNK2cimOxH96o1tCw6FT3iof/zpZ8NwKuIcWnZ4+QtfmY+1+gsn+RGZGz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=nUPjaBdqAoQUDkHZGPBM7AxthoaRw5U8BLaztyv8kOA=;
	b=A6xH3bxIehizyAQgvsfuhLIMYaJbP/1Cdc1ob72i5JabtxP4z6HSpysWmHzv1nvZ1gJC
	 ytjQmh0IFVZjckrFEtHJ65GyszZo8m2RcyG4VinvEnpDUtstN9h1X+a9gxGIFpCZyajyW
	 3ki8Gs/LcJIFEwC2GbXEqFUp7v2q5BlupfqO+2r6u4TarY1oJPyj4TpwQ2B81Mi+RtX39
	 aTpIqHF2U+F6QYojxjfteNegSIrJnAaMEsLFQ+8bplTfepYvYlhJxPuN6DH+bvQpC8e3s
	 dJ3ElZELt/DUwhmQq6mPcw6NIegkbqd0OilD4tO+fqAMJv9pp1KO1nyHdxySZBBdUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h1bQhOkG;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4850860A6F41
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4850860A6F41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h1bQhOkG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so22209915e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260541; x=1797865341; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nUPjaBdqAoQUDkHZGPBM7AxthoaRw5U8BLaztyv8kOA=;
        b=h1bQhOkGFMUvhJaobCEBcrC2h0EnNWG0wJr3w8lLCiNp9xPHbSM7R5/h5tMupufIZD
         TStYevK1d0MrSfLvWciPRVMzvADzeiekYBzQJwmOezsh8KpB608JhayhXqJRmteR5/Uy
         +DSgl6+DDX4k2A+FeH1jCpJYfXZr12q+oorRe2ZhK+hYGvHRr4hXNSlqPUnuXBOcHIPT
         1zocIFlDhoZ0U5NMGxkZpQGUdCknWmXtBTlXGbTpYRHcsOM+W6PQW8JHCewIBMOtO69E
         USEjnY9LzbP6OvY+BlsgX7bgImZqZql6+/o6oAgzJ0H1RvZeWUzoMUnZDTUT7y4BNPL4
         EhQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260541; x=1797865341;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUPjaBdqAoQUDkHZGPBM7AxthoaRw5U8BLaztyv8kOA=;
        b=YimhX7KhrZCh/U7HS23puVdWQt9FlEmngF4AZI0daLFR+16TwnmqmUdMVjk7jqGXW1
         2Gcy5veqdVnMAg22KBEknQYW8Z2XSNd363Y9B44TK9cPVhO7zjm3OjUnwOHH/bi9qU4p
         Ras0GpafK0xsK06JyY0W7PkBzyDK2gAvXOgiE4vsxFy0TKb/4kpT+P6oIeyRFUaLzgiC
         8xAATX+majZ+srQBB8lsT9CSMnV4Zzyy23qQkoa67FEiMi1rz3++BaMO/s6zUqfC0EY0
         U43RhZj5/PyMCXq+rh2Tc/ywOERQYYjBdhYeKrHxvpwDJ4JvKgH6oaRcUqmi99D2DcIF
         +v7A==
X-Gm-Message-State: APuU4Z+R3UNj4/omoad0dVMOsvg4t1J+01/0i50S3Qf89hNrjqNlR50O
	DOI7wvFAQOtZ6Wrl8GO5ul/5sdBtSHlK3fK3znlHzubxbFJTU5egtQkhDXeaFXRYA2vCA97cfF+
	BYUCE
X-Gm-Gg: AZFdTZfDQgdatjdbKaF2aZc9uscugGnGdsDzvAIFqfA6761KkZPIy/dhxh1xGjHfxRG
	G99V09Umw3SyYQoolVnxFW31m1+Q42Sprfi564tPXT0Mi4N7NvMHVDFHHh9SKJYFgsINKXEViht
	aAsCpRx15UK8oXW8WPoV3DdncGK8R06xmh/n79mFq5aWejZGD7rtfGhk9c/m97GXvZ4RROpPoXk
	r3Zgy+dZAwUt/jr0p6Ie8oUqRF29dBpCuawyaucV6oriKWqz7yy5qeQWxz1osxH8OiOQvqLxa/B
	6olX4rtT49o/hZuT/HiaVfLZjC73Unj39aMhU+C76ov8APSR9SdV/1YzQAdXJ/cdA5LGjoNsMqf
	Iq5IyaCnijeY17Ef3mgNE77XNeCwn/9v1DJ0ZqrMu2i1x+YiwSZL1JGbyrwfj4X5++1x32OuPJJ
	N9RvY7Rx1JzpkhTuMqPh7xMhs4AfgJmJGgXchMRjEtJJb/TFE+cZQAP0IcNO4blq755AVlu53oQ
	3J9aWGRDX3mu2YCdCz+jDo7cf6jqWJtv+cDkObwsagDb3KdDHnejEZK/2qPtA/ZQwLdGH4Fkjp/
	LqOe6b2OxMG9Vz95mDyQrqNOCH1LlnCj
X-Received: by 2002:a05:600c:b8d:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc367893c8mr121027385e9.0.1797260540526;
        Mon, 14 Dec 2026 07:02:20 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:20 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:21 +0000
Subject: [PATCH v3 16/36] perf auxtrace: Add a time field to auxtrace
 buffers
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
Message-Id: <20261214-james-coresight-jit-v3-16-ded477841da5@linaro.org>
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

Add a time field to struct auxtrace_buffer and pass it in through
auxtrace_queues__add_event().

Coresight will use this to store the time of the AUX record associated
with a buffer. None of the existing callers use it yet, so pass 0.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/arm-spe.c        | 2 +-
 tools/perf/util/auxtrace.c       | 5 +++--
 tools/perf/util/auxtrace.h       | 4 +++-
 tools/perf/util/cs-etm.c         | 2 +-
 tools/perf/util/intel-bts.c      | 2 +-
 tools/perf/util/intel-pt.c       | 4 ++--
 tools/perf/util/powerpc-vpadtl.c | 2 +-
 tools/perf/util/s390-cpumsf.c    | 2 +-
 8 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/arm-spe.c b/tools/perf/util/arm-spe.c
index 8d95df23be6f..0430c3e7c3c6 100644
--- a/tools/perf/util/arm-spe.c
+++ b/tools/perf/util/arm-spe.c
@@ -1510,7 +1510,7 @@ static int arm_spe_process_auxtrace_event(struct perf_session *session,
 		}
 
 		err = auxtrace_queues__add_event(&spe->queues, session, event,
-				data_offset, &buffer);
+				data_offset, 0, &buffer);
 		if (err)
 			return err;
 
diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
index 1a69a102db6c..a62304faa6db 100644
--- a/tools/perf/util/auxtrace.c
+++ b/tools/perf/util/auxtrace.c
@@ -431,7 +431,7 @@ static int auxtrace_queues__add_buffer(struct auxtrace_queues *queues,
 int auxtrace_queues__add_event(struct auxtrace_queues *queues,
 			       struct perf_session *session,
 			       union perf_event *event, off_t data_offset,
-			       struct auxtrace_buffer **buffer_ptr)
+			       u64 time, struct auxtrace_buffer **buffer_ptr)
 {
 	struct auxtrace_buffer buffer = {
 		.pid = -1,
@@ -441,6 +441,7 @@ int auxtrace_queues__add_event(struct auxtrace_queues *queues,
 		.offset = event->auxtrace.offset,
 		.reference = event->auxtrace.reference,
 		.size = event->auxtrace.size,
+		.time = time,
 	};
 	unsigned int idx = event->auxtrace.idx;
 
@@ -469,7 +470,7 @@ static int auxtrace_queues__add_indexed_event(struct auxtrace_queues *queues,
 		}
 		file_offset += event->header.size;
 		err = auxtrace_queues__add_event(queues, session, event,
-						 file_offset, NULL);
+						 file_offset, 0, NULL);
 	}
 out:
 	return err;
diff --git a/tools/perf/util/auxtrace.h b/tools/perf/util/auxtrace.h
index 980acb2dc687..4be0c33a08e9 100644
--- a/tools/perf/util/auxtrace.h
+++ b/tools/perf/util/auxtrace.h
@@ -248,6 +248,7 @@ struct auxtrace {
  * @buffer_nr: used to number each buffer
  * @use_size: implementation actually only uses this number of bytes
  * @use_data: implementation actually only uses data starting at this address
+ * @time: PERF_SAMPLE_TIME associated with the trace
  */
 struct auxtrace_buffer {
 	struct list_head	list;
@@ -266,6 +267,7 @@ struct auxtrace_buffer {
 	u64			buffer_nr;
 	size_t			use_size;
 	void			*use_data;
+	u64			time;
 };
 
 /**
@@ -533,7 +535,7 @@ int auxtrace_queues__init(struct auxtrace_queues *queues);
 int auxtrace_queues__add_event(struct auxtrace_queues *queues,
 			       struct perf_session *session,
 			       union perf_event *event, off_t data_offset,
-			       struct auxtrace_buffer **buffer_ptr);
+			       u64 time, struct auxtrace_buffer **buffer_ptr);
 struct auxtrace_queue *
 auxtrace_queues__sample_queue(struct auxtrace_queues *queues,
 			      struct perf_sample *sample,
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 32a2f4a32e85..374375b7c55a 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3328,7 +3328,7 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64
 			  " tid: %d cpu: %d\n", frag_size, frag_start, sample->tid, sample->cpu);
 		err = auxtrace_queues__add_event(&etm->queues, session, &auxtrace_fragment,
-						 file_offset, NULL);
+						 file_offset, 0, NULL);
 		if (err)
 			return err;
 
diff --git a/tools/perf/util/intel-bts.c b/tools/perf/util/intel-bts.c
index 4c9cca3acb6c..976989fa32b0 100644
--- a/tools/perf/util/intel-bts.c
+++ b/tools/perf/util/intel-bts.c
@@ -660,7 +660,7 @@ static int intel_bts_process_auxtrace_event(struct perf_session *session,
 		}
 
 		err = auxtrace_queues__add_event(&bts->queues, session, event,
-						 data_offset, &buffer);
+						 data_offset, 0, &buffer);
 		if (err)
 			return err;
 
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 9b7d315ca391..363a16e4a5ca 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -3916,7 +3916,7 @@ static int intel_pt_process_auxtrace_event(struct perf_session *session,
 		}
 
 		err = auxtrace_queues__add_event(&pt->queues, session, event,
-						 data_offset, &buffer);
+						 data_offset, 0, &buffer);
 		if (err)
 			return err;
 
@@ -3943,7 +3943,7 @@ static int intel_pt_queue_data(struct perf_session *session,
 
 	if (event) {
 		return auxtrace_queues__add_event(&pt->queues, session, event,
-						  data_offset, NULL);
+						  data_offset, 0, NULL);
 	}
 
 	if (sample->time && sample->time != (u64)-1)
diff --git a/tools/perf/util/powerpc-vpadtl.c b/tools/perf/util/powerpc-vpadtl.c
index 032864e3884a..1ffdf880bcf4 100644
--- a/tools/perf/util/powerpc-vpadtl.c
+++ b/tools/perf/util/powerpc-vpadtl.c
@@ -562,7 +562,7 @@ static int powerpc_vpadtl_process_auxtrace_event(struct perf_session *session,
 	}
 
 	err = auxtrace_queues__add_event(&vpa->queues, session, event,
-			data_offset, &buffer);
+			data_offset, 0, &buffer);
 
 	if (err)
 		return err;
diff --git a/tools/perf/util/s390-cpumsf.c b/tools/perf/util/s390-cpumsf.c
index c17dbe232c54..d192326eee1b 100644
--- a/tools/perf/util/s390-cpumsf.c
+++ b/tools/perf/util/s390-cpumsf.c
@@ -980,7 +980,7 @@ s390_cpumsf_process_auxtrace_event(struct perf_session *session,
 	}
 
 	err = auxtrace_queues__add_event(&sf->queues, session, event,
-					 data_offset, &buffer);
+					 data_offset, 0, &buffer);
 	if (err)
 		return err;
 

-- 
2.43.0

