Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260546;
	b=PFCar3Vwml1Xt1GFo2yGxemPBCmkkq3dnMqb/wboJWt0xPiBb7RIik1wrYu5ZEFes34z
	 Rdi2EybijhXfrmn+ql8F+1gyVonb2sRP0oZxPbwUBavdm8yfYn0RIsVWvwMTA/S9d+3Uh
	 C1Ou40BnIPdoxeZWH94hUHr4lPZhl0lZS4iwhSN19Pmp/MB3bmw+NnLnq0YgjWUdxUjTg
	 t+KhD38f0BjtSP6/w31rguPIxH3GKo4p4CCzNOl+fmK83+kRNwVToAKXRvoqqyMtI8I4r
	 MBmgMo2xAQRIQSRcs6sXbTezJSpkjLnuUsZS0tuZVhnE3335l5KjlNr2bkIsULCrdEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=XofhGXcrpNeJ/KZrM+OVa/1DWnviGz+wtdAKwP6UFEA=;
	b=ZzcxdDDcuiz6GnH/Y14IRw6sL+86fMIGbcDnVcFSO88aVzQuUyuy2jAV1xHEKYmYcPh/
	 aiafl9ez/Xd2XP/wukHFBESBGWRAPO/518yDn+ujBjdMm0YeyMid/rv4f46fUw27Hz37n
	 qybTwRwQwgsX9EBhSFzDiBVfziAaPtT13DqJQc++s3FER35dN2xPd1CTbA7EdQH/H4e40
	 xDe5AicJBuz9awKGnX0OatFpnMtSRXCCx8MEFgvwK0ga9X7+t+qGryrME0f3hbx7HZZYb
	 pKs5A3kbJyl4VtkRlNjTj8oDG9vZTcBA6rGy+NdsxiGrbBYW3Cl+rja4QeAcCNlgecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qPOeVsJu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF3060A2619
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF3060A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qPOeVsJu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so2146672f8f.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260544; x=1797865344; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XofhGXcrpNeJ/KZrM+OVa/1DWnviGz+wtdAKwP6UFEA=;
        b=qPOeVsJuveKSu3JO9USBUJt2+F2QgC51LkhPUEpmB44Qf5Mb/aYSQYVxjgrvKDze3j
         KUAGkPdwDATS8idzOCdeJDpuaPzpWTfI57OjZFRRnzt4TF7Sg6Ni5pkH37md4BJkM87Z
         x5QcjGuonbnr5R3kUvh/QkLllWB5eoUpuCYbnyOB7i5w/Fkjk1L14c5gQgHm0NVOKXKb
         JtAxmb10muSh2rAgshUzauMxryTSFIm8lZa6ICGejixYC8Vjjiw18w/EZVxzpetaAKTQ
         ULJ0LQQVw7GuBNPpUJu5TohDNVZ32mO6gBWicO48ZWvZAhNSkexZUI8N2z4X0YzcJLFO
         KT+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260544; x=1797865344;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XofhGXcrpNeJ/KZrM+OVa/1DWnviGz+wtdAKwP6UFEA=;
        b=oNABOqDXV9HPRiy/70Ti4Xc9xM7rrgDAXKPUpQDo6IlFx+PH+K8ipDpZ1/SMKkqpcy
         qFx2OqAEqSrHoW9Dv5+31E/BMVZ2ohDQnY2cUAmwEAMC1JCb2yQycF/hgaDojTbIRqfS
         Q9EUpzqmE+I8YahzFXtGMP7n+HW0vzMA4Ix2DiEmfE80OeHZvMfFq2sKcGjB31XFw9i7
         lWAinRRVBqWpIXPTtUHs1jIzVB7jeb1eArhH2GvLfEGK+UGun/QYV6/q5OyCIvMGUIib
         uunYlp4aqKVXqBYEn5jGyFUTzmSiaBSrAI/+8ktV5Ey43sSjS7bQyUNsO/6qrLnQMcp0
         HH0w==
X-Gm-Message-State: APuU4Z/XonvmS5gw22AySyDZE1PfQWEHGQv/32ZIgvYJLe4PDa0AgmX5
	Lctmwbt+V6QUTXx2VaT4LfCw3qNSQ4Yky05jR5gmMt8eAUQR3I/t5hrYF+L7MjlJSOrF9JYrVOf
	rlCut
X-Gm-Gg: AZFdTZd+mc+CDbPiZkXp7omf49dpvRReCSA6qZeI0//VXeFhCqUFkSrZb2kx3qnd/6F
	vGtMj4h5zG1oF33NGjH9forjNYBnn72deRE0C+ARliXF3QiOYoc7elRambwxp5jP5gIanm4JcpK
	q0xedXfJyqsVAt+jvAReR5a05H4bW0R5m6dM7mz8z7HzcYrWX0Ktol2wIGMFzdfNqxCWT7hT9ud
	YYyYjYclBAF0A90bO9Fj0LUtUoSCXv5s2larXHaWrWmN2uiE92tVQ8WChrhQ12keLGInQsyIuNt
	fMe/6knNCR4zQsBaO5N/itYWqX5jxspBtANkCIxWPUOqmRKSklCYZqhRfX9XHswrogi0CjmvYbe
	b2VpMTow5ztRBvCju/r72TYJ7BVz6i7B6E01mTeZaYbxDNYU2henDyJqCPbx702BvnU57fCU8uQ
	q6r5YrPGuhhU01b2hz959MVNGIaUc4JTz5tSmdenkJFOICUQjDSgUQBpEW9Frc3zSfixTkr7khs
	aIdoBEd9lR0enZDZSWeJ2rSBsHI6A5WgZdNhVOgTtY/MsoqHwfl0I3zSg2J1ZNUNrfpcV9Flcwq
	7ESj9f2yUdKDyafZGAjLoCQ834RqB1JGhbPn/15zR0CitY2N7rggXQ==
X-Received: by 2002:a05:600d:82f1:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc36876038mr118906835e9.5.1797260544128;
        Mon, 14 Dec 2026 07:02:24 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:23 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:24 +0000
Subject: [PATCH v3 19/36] perf cs-etm: Decode in order of Perf samples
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
Message-Id: <20261214-james-coresight-jit-v3-19-ded477841da5@linaro.org>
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

Replace all the special case paths for various combinations of
per-thread and timestamped/non-timestamped decode with a single ordered
decode path. By assigning the timestamp from the aux records to trace
without timestamps, the ordered decode produces the same results as if
decoding was done in file order. Non-virtual timestamps can't be
compared to Perf events but they can still order trace between queues.

There are now only two operations on the ordered decode heap, push and
pop. Pushing decodes up to the next timestamp, stops and adds to the
heap. If there are no timestamps, pushing adds the next packet to the
heap. Every queue is pushed once at the start, and then again each time
it's popped.

Update the per-thread test now that the output is correct for platforms
with virtual timestamps and slightly improved for ones without.

In per-thread mode, priming the heap indirectly results in looking up
the threads and assigning them to the contexts. This appears to be too
early to do the lookup, but it's not. In per-thread mode all threads
already exist in the thread map, so we don't need to wait for fork
records.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread.sh |  45 ++-
 tools/perf/util/cs-etm.c                       | 388 +++++++------------------
 2 files changed, 128 insertions(+), 305 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/tests/shell/coresight/per-thread.sh
index 8a1ab9d8f1e7..bc17b6046c4c 100755
--- a/tools/perf/tests/shell/coresight/per-thread.sh
+++ b/tools/perf/tests/shell/coresight/per-thread.sh
@@ -27,22 +27,35 @@ perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -- \
 echo "Decoding..."
 perf script -i "$tmpdir/data" --itrace=b -F comm,cpu 2> /dev/null | \
 	grep -Eo '(taskset|true).*(\[[0-9]+\])' | \
-	uniq | tail -n 3 > "$tmpdir/script" 2>/dev/null
-
-# Check that the decode says it ran on CPU 0, 1, 2, in that order. TODO: The
-# correct result should be "taskset [0,1,2], true 2" but we don't decode trace
-# in order of the Perf events yet, so everything is associated with the last
-# exec.
-cat > "$tmpdir/expected" << EOF
-true [000]
-true [001]
-true [002]
-EOF
-
-if ! diff -q "$tmpdir/script" "$tmpdir/expected"; then
-	echo "FAIL: per-thread output doesn't match expected:"
-	cat "$tmpdir/script"
-	exit 1
+	uniq > "$tmpdir/script" 2>/dev/null
+
+
+# Check that the decode says it ran on CPU 0, 1, 2, in that order. With
+# virtual timestamps the process name is also accurate.
+check_line()
+{
+	if ! sed -n "${1}p" "$tmpdir/procs" | grep -Eqx "$2"; then
+		echo "FAIL: per-thread output doesn't match expected on line $1:"
+		cat "$tmpdir/script"
+		exit 1
+	fi
+}
+
+if grep -qx '1' /sys/bus/coresight/devices/et*0/ts_source 2>/dev/null; then
+	tail -n 4 "$tmpdir/script" > "$tmpdir/procs"
+	check_line 1 'taskset \[000\]'
+	check_line 2 'taskset \[001\]'
+	check_line 3 'taskset \[002\]'
+	check_line 4 'true \[002\]'
+else
+	# No virtual timestamps means decoding is in order of AUX records, which
+	# are not guaranteed to be in order of COMM records. The last 'true'
+	# will be correct because tracing is always stopped after the last
+	# process was started.
+	tail -n 3 "$tmpdir/script" > "$tmpdir/procs"
+	check_line 1 '(true|taskset) \[000\]'
+	check_line 2 '(true|taskset) \[001\]'
+	check_line 3 'true \[002\]'
 fi
 
 exit 0
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index b6cd263be7cc..9c0dcf29bcda 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -128,9 +128,8 @@ struct cs_etm_queue {
 	u32 sink_id;
 };
 
-static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm);
-static int cs_etm__process_timeless_queues(struct cs_etm_auxtrace *etm,
-					   pid_t tid);
+static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp);
+static int cs_etm__flush_queues(struct cs_etm_auxtrace *etm);
 static int cs_etm__get_data_block(struct cs_etm_queue *etmq);
 static int cs_etm__decode_data_block(struct cs_etm_queue *etmq);
 static int cs_etm__metadata_get_trace_id(u8 *trace_chan_id, u64 *cpu_metadata);
@@ -151,6 +150,7 @@ static int cs_etm__metadata_set_trace_id(u8 trace_chan_id, u64 *cpu_metadata);
 #define TO_QUEUE_NR(cs_queue_nr) (cs_queue_nr >> 16)
 #define TO_TRACE_CHAN_ID(cs_queue_nr) (cs_queue_nr & 0x0000ffff)
 #define SINK_UNSET ((u32) -1)
+#define MAX_TIMESTAMP (~0ULL)
 
 static u32 cs_etm__get_v7_protocol_version(u32 etmidr)
 {
@@ -288,6 +288,10 @@ static int cs_etm__map_trace_id(struct cs_etm_queue *etmq, u8 trace_chan_id,
 
 static struct cs_etm_queue *cs_etm__get_queue(struct cs_etm_auxtrace *etm, int cpu)
 {
+	/* Old per-thread files have no CPU on AUX events (before v6.4) */
+	if (cpu == -1)
+		cpu = 0;
+
 	if (cpu < 0 || cpu >= (int)etm->queues.nr_queues)
 		return NULL;
 
@@ -640,20 +644,6 @@ static void cs_etm__clear_packet_queue(struct cs_etm_packet_queue *queue)
 	}
 }
 
-static void cs_etm__clear_all_packet_queues(struct cs_etm_queue *etmq)
-{
-	int idx;
-	struct int_node *inode;
-	struct cs_etm_traceid_queue *tidq;
-	struct intlist *traceid_queues_list = etmq->traceid_queues_list;
-
-	intlist__for_each_entry(inode, traceid_queues_list) {
-		idx = (int)(intptr_t)inode->priv;
-		tidq = etmq->traceid_queues[idx];
-		cs_etm__clear_packet_queue(&tidq->packet_queue);
-	}
-}
-
 static int cs_etm__init_traceid_queue(struct cs_etm_queue *etmq,
 				      struct cs_etm_traceid_queue *tidq,
 				      u8 trace_chan_id)
@@ -960,21 +950,19 @@ static int cs_etm__flush_events(struct perf_session *session,
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
 						   struct cs_etm_auxtrace,
 						   auxtrace);
+	int ret;
+
 	if (dump_trace || auxtrace__dont_decode(session))
 		return 0;
 
 	if (!tool->ordered_events)
 		return -EINVAL;
 
-	if (!etm->has_timestamps) {
-		/*
-		 * Pass tid = -1 to process all queues. But likely they will have
-		 * already been processed on PERF_RECORD_EXIT anyway.
-		 */
-		return cs_etm__process_timeless_queues(etm, -1);
-	}
+	ret = cs_etm__pop_heap(etm, MAX_TIMESTAMP);
+	if (ret)
+		return ret;
 
-	return cs_etm__process_timestamped_queues(etm);
+	return cs_etm__flush_queues(etm);
 }
 
 static void cs_etm__free_traceid_queues(struct cs_etm_queue *etmq)
@@ -1324,75 +1312,40 @@ static int cs_etm__setup_queue(struct cs_etm_auxtrace *etm,
 	return 0;
 }
 
-static int cs_etm__queue_first_cs_timestamp(struct cs_etm_auxtrace *etm,
-					    struct cs_etm_queue *etmq,
-					    unsigned int queue_nr)
+/*
+ * Decode up to the next timestamp or packet and add the queue to the heap. The
+ * queue isn't added when there is no more data.
+ */
+static int cs_etm__add_to_heap(struct cs_etm_queue *etmq)
 {
-	int ret = 0;
+	struct cs_etm_auxtrace *etm = etmq->etm;
+	int ret;
 	unsigned int cs_queue_nr;
 	u8 trace_chan_id;
 	u64 cs_timestamp;
 
-	/*
-	 * We are under a CPU-wide trace scenario.  As such we need to know
-	 * when the code that generated the traces started to execute so that
-	 * it can be correlated with execution on other CPUs.  So we get a
-	 * handle on the beginning of traces and decode until we find a
-	 * timestamp.  The timestamp is then added to the auxtrace min heap
-	 * in order to know what nibble (of all the etmqs) to decode first.
-	 */
-	while (1) {
-		/*
-		 * Fetch an aux_buffer from this etmq.  Bail if no more
-		 * blocks or an error has been encountered.
-		 */
+	do {
 		ret = cs_etm__get_data_block(etmq);
 		if (ret <= 0)
-			goto out;
+			return ret;
 
-		/*
-		 * Run decoder on the trace block.  The decoder will stop when
-		 * encountering a CS timestamp, a full packet queue or the end of
-		 * trace for that block.
-		 */
 		ret = cs_etm__decode_data_block(etmq);
 		if (ret)
-			goto out;
-
-		/*
-		 * Function cs_etm_decoder__do_{hard|soft}_timestamp() does all
-		 * the timestamp calculation for us.
-		 */
-		cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
-
-		/* We found a timestamp, no need to continue. */
-		if (cs_timestamp)
-			break;
+			return ret;
+	} while (!etmq->ready_chan_id);
 
-		/*
-		 * We didn't find a timestamp so empty all the traceid packet
-		 * queues before looking for another timestamp packet, either
-		 * in the current data block or a new one.  Packets that were
-		 * just decoded are useless since no timestamp has been
-		 * associated with them.  As such simply discard them.
-		 */
-		cs_etm__clear_all_packet_queues(etmq);
-	}
+	cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
 
 	/*
 	 * We have a timestamp.  Add it to the min heap to reflect when
 	 * instructions conveyed by the range packets of this traceID queue
-	 * started to execute.  Once the same has been done for all the traceID
-	 * queues of each etmq, redenring and decoding can start in
-	 * chronological order.
+	 * started to execute.
 	 *
-	 * Note that packets decoded above are still in the traceID's packet
-	 * queue and will be processed in cs_etm__process_timestamped_queues().
+	 * Note that any packets decoded above are still in the traceID's packet
+	 * queue and will be processed later.
 	 */
-	cs_queue_nr = TO_CS_QUEUE_NR(queue_nr, trace_chan_id);
-	ret = auxtrace_heap__add(&etm->heap, cs_queue_nr, cs_timestamp);
-out:
-	return ret;
+	cs_queue_nr = TO_CS_QUEUE_NR(etmq->queue_nr, trace_chan_id);
+	return auxtrace_heap__add(&etm->heap, cs_queue_nr, cs_timestamp);
 }
 
 static inline int cs_etm__t32_instr_size(struct cs_etm_queue *etmq,
@@ -2754,159 +2707,15 @@ static int cs_etm__process_traceid_queue(struct cs_etm_queue *etmq,
 	return ret;
 }
 
-static void cs_etm__clear_all_traceid_queues(struct cs_etm_queue *etmq)
-{
-	int idx;
-	struct int_node *inode;
-	struct cs_etm_traceid_queue *tidq;
-	struct intlist *traceid_queues_list = etmq->traceid_queues_list;
-
-	intlist__for_each_entry(inode, traceid_queues_list) {
-		idx = (int)(intptr_t)inode->priv;
-		tidq = etmq->traceid_queues[idx];
-
-		/* Ignore return value */
-		cs_etm__process_traceid_queue(etmq, tidq);
-	}
-}
-
-static int cs_etm__run_per_thread_timeless_decoder(struct cs_etm_queue *etmq)
-{
-	int err = 0;
-	struct cs_etm_traceid_queue *tidq;
-
-	tidq = cs_etm__etmq_get_traceid_queue(etmq, CS_ETM_PER_THREAD_TRACEID);
-	if (!tidq)
-		return -EINVAL;
-
-	/* Go through each buffer in the queue and decode them one by one */
-	while (1) {
-		err = cs_etm__get_data_block(etmq);
-		if (err <= 0)
-			return err;
-
-		/* Run trace decoder until buffer consumed or end of trace */
-		do {
-			err = cs_etm__decode_data_block(etmq);
-			if (err)
-				return err;
-
-			/*
-			 * Process each packet in this chunk, nothing to do if
-			 * an error occurs other than hoping the next one will
-			 * be better.
-			 */
-			err = cs_etm__process_traceid_queue(etmq, tidq);
-
-		} while (etmq->buf_len);
-
-		if (err == 0)
-			/* Flush any remaining branch stack entries */
-			err = cs_etm__end_block(etmq, tidq);
-	}
-
-	return err;
-}
-
-static int cs_etm__run_per_cpu_timeless_decoder(struct cs_etm_queue *etmq)
-{
-	int idx, err = 0;
-	struct cs_etm_traceid_queue *tidq;
-	struct int_node *inode;
-
-	/* Go through each buffer in the queue and decode them one by one */
-	while (1) {
-		err = cs_etm__get_data_block(etmq);
-		if (err <= 0)
-			return err;
-
-		/* Run trace decoder until buffer consumed or end of trace */
-		do {
-			err = cs_etm__decode_data_block(etmq);
-			if (err)
-				return err;
-
-			/*
-			 * cs_etm__run_per_thread_timeless_decoder() runs on a
-			 * single traceID queue because each TID has a separate
-			 * buffer. But here in per-cpu mode we need to iterate
-			 * over each channel instead.
-			 */
-			intlist__for_each_entry(inode,
-						etmq->traceid_queues_list) {
-				idx = (int)(intptr_t)inode->priv;
-				tidq = etmq->traceid_queues[idx];
-				cs_etm__process_traceid_queue(etmq, tidq);
-			}
-		} while (etmq->buf_len);
-
-		intlist__for_each_entry(inode, etmq->traceid_queues_list) {
-			idx = (int)(intptr_t)inode->priv;
-			tidq = etmq->traceid_queues[idx];
-			/* Flush any remaining branch stack entries */
-			err = cs_etm__end_block(etmq, tidq);
-			if (err)
-				return err;
-		}
-	}
-
-	return err;
-}
-
-static int cs_etm__process_timeless_queues(struct cs_etm_auxtrace *etm,
-					   pid_t tid)
-{
-	unsigned int i;
-	struct auxtrace_queues *queues = &etm->queues;
-
-	for (i = 0; i < queues->nr_queues; i++) {
-		struct auxtrace_queue *queue = &etm->queues.queue_array[i];
-		struct cs_etm_queue *etmq = queue->priv;
-		struct cs_etm_traceid_queue *tidq;
-
-		if (!etmq)
-			continue;
-
-		if (etm->per_thread_decoding) {
-			tidq = cs_etm__etmq_get_traceid_queue(
-				etmq, CS_ETM_PER_THREAD_TRACEID);
-
-			if (!tidq)
-				continue;
-
-			if (tid == -1 || thread__tid(tidq->frontend_thread) == tid)
-				cs_etm__run_per_thread_timeless_decoder(etmq);
-		} else
-			cs_etm__run_per_cpu_timeless_decoder(etmq);
-	}
-
-	return 0;
-}
-
-static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
+static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 {
 	int ret = 0;
-	unsigned int cs_queue_nr, queue_nr, i;
+	unsigned int cs_queue_nr, queue_nr;
 	u8 trace_chan_id;
-	u64 cs_timestamp;
 	struct auxtrace_queue *queue;
 	struct cs_etm_queue *etmq;
 	struct cs_etm_traceid_queue *tidq;
 
-	/*
-	 * Pre-populate the heap with one entry from each queue so that we can
-	 * start processing in time order across all queues.
-	 */
-	for (i = 0; i < etm->queues.nr_queues; i++) {
-		etmq = etm->queues.queue_array[i].priv;
-		if (!etmq)
-			continue;
-
-		ret = cs_etm__queue_first_cs_timestamp(etm, etmq, i);
-		if (ret)
-			return ret;
-	}
-
 	while (1) {
 		if (!etm->heap.heap_cnt)
 			break;
@@ -2918,6 +2727,17 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 		queue = &etm->queues.queue_array[queue_nr];
 		etmq = queue->priv;
 
+		/* Don't go further than the trace timestamp or collection time */
+		if (etm->has_virtual_ts) {
+			if (etm->heap.heap_array[0].ordinal >= timestamp)
+				break;
+		} else {
+			/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
+			if (timestamp != MAX_TIMESTAMP &&
+			    etmq->buffer->time >= timestamp)
+				break;
+		}
+
 		/*
 		 * Remove the top entry from the heap since we are about
 		 * to process it.
@@ -2936,7 +2756,7 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 		}
 
 		/*
-		 * Packets associated with this timestamp are already in
+		 * Packets associated with this timestamp, if any, are already in
 		 * the etmq's traceID queue, so process them.
 		 */
 		ret = cs_etm__process_traceid_queue(etmq, tidq);
@@ -2944,53 +2764,25 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 			goto out;
 
 		/*
-		 * Packets for this timestamp have been processed, time to
-		 * move on to the next timestamp, fetching a new auxtrace_buffer
-		 * if need be.
-		 */
-refetch:
-		ret = cs_etm__get_data_block(etmq);
-		if (ret < 0)
-			goto out;
-
-		/*
-		 * No more auxtrace_buffers to process in this etmq, simply
-		 * move on to another entry in the auxtrace_heap.
+		 * Add the next timestamp or decoded packets to the min heap.
+		 * Packets will be processed and synthesized during the next call
+		 * to cs_etm__process_traceid_queue() for this queue/traceID.
 		 */
-		if (!ret)
-			continue;
-
-		ret = cs_etm__decode_data_block(etmq);
+		ret = cs_etm__add_to_heap(etmq);
 		if (ret)
 			goto out;
-
-		cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
-
-		if (!cs_timestamp) {
-			/*
-			 * Function cs_etm__decode_data_block() returns when
-			 * there is no more traces to decode in the current
-			 * auxtrace_buffer OR when a timestamp has been
-			 * encountered on any of the traceID queues.  Since we
-			 * did not get a timestamp, there is no more traces to
-			 * process in this auxtrace_buffer.  As such empty and
-			 * flush all traceID queues.
-			 */
-			cs_etm__clear_all_traceid_queues(etmq);
-
-			/* Fetch another auxtrace_buffer for this etmq */
-			goto refetch;
-		}
-
-		/*
-		 * Add to the min heap the timestamp for packets that have
-		 * just been decoded.  They will be processed and synthesized
-		 * during the next call to cs_etm__process_traceid_queue() for
-		 * this queue/traceID.
-		 */
-		cs_queue_nr = TO_CS_QUEUE_NR(queue_nr, trace_chan_id);
-		ret = auxtrace_heap__add(&etm->heap, cs_queue_nr, cs_timestamp);
 	}
+out:
+	return ret;
+}
+
+/* Flush any branch stack entries left over once all trace is decoded */
+static int cs_etm__flush_queues(struct cs_etm_auxtrace *etm)
+{
+	int ret = 0;
+	unsigned int i;
+	struct cs_etm_queue *etmq;
+	struct cs_etm_traceid_queue *tidq;
 
 	for (i = 0; i < etm->queues.nr_queues; i++) {
 		struct int_node *inode;
@@ -3009,7 +2801,7 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 				return ret;
 		}
 	}
-out:
+
 	return ret;
 }
 
@@ -3075,6 +2867,7 @@ static int cs_etm__process_event(struct perf_session *session,
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
 						   struct cs_etm_auxtrace,
 						   auxtrace);
+	int ret = 0;
 
 	if (dump_trace || auxtrace__dont_decode(session))
 		return 0;
@@ -3085,34 +2878,31 @@ static int cs_etm__process_event(struct perf_session *session,
 	}
 
 	switch (event->header.type) {
-	case PERF_RECORD_EXIT:
-		/*
-		 * Don't need to wait for cs_etm__flush_events() in per-thread mode to
-		 * start the decode because we know there will be no more trace from
-		 * this thread. All this does is emit samples earlier than waiting for
-		 * the flush in other modes, but with timestamps it makes sense to wait
-		 * for flush so that events from different threads are interleaved
-		 * properly.
-		 */
-		if (etm->per_thread_decoding && !etm->has_timestamps)
-			return cs_etm__process_timeless_queues(etm,
-							       event->fork.tid);
-		break;
-
 	case PERF_RECORD_ITRACE_START:
-		return cs_etm__process_itrace_start(etm, event);
+		ret = cs_etm__process_itrace_start(etm, event);
+		if (ret)
+			return ret;
+		break;
 
 	case PERF_RECORD_SWITCH_CPU_WIDE:
-		return cs_etm__process_switch_cpu_wide(etm, event, sample);
+		ret = cs_etm__process_switch_cpu_wide(etm, event, sample);
+		if (ret)
+			return ret;
+		break;
 
 	case PERF_RECORD_SWITCH:
-		return cs_etm__process_switch(etm, sample);
-
+		ret = cs_etm__process_switch(etm, sample);
+		if (ret)
+			return ret;
+		break;
 
 	default:
 		break;
 	}
 
+	if (sample->time && sample->time != (u64)-1)
+		return cs_etm__pop_heap(etm, sample->time);
+
 	return 0;
 }
 
@@ -3290,9 +3080,7 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 	frag_end = min(aux_end, auxtrace_end);
 
 	if (frag_start < frag_end) {
-		/* Old per-thread files have no CPU (before v6.4) */
-		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
-		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
+		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, sample->cpu);
 
 		if (!etmq)
 			return -EINVAL;
@@ -3619,6 +3407,23 @@ static void cs_etm__timestamp_opts_init(struct cs_etm_auxtrace *etm)
 	}
 }
 
+static int cs_etm__prime_heap(struct cs_etm_auxtrace *etm)
+{
+	unsigned int i;
+	int ret;
+
+	if (dump_trace)
+		return 0;
+
+	for (i = 0; i < etm->queues.nr_queues; i++) {
+		ret = cs_etm__add_to_heap(etm->queues.queue_array[i].priv);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 int cs_etm__process_auxtrace_info_full(union perf_event *event,
 				       struct perf_session *session)
 {
@@ -3857,9 +3662,14 @@ int cs_etm__process_auxtrace_info_full(union perf_event *event,
 	if (err)
 		goto err_free_queues;
 
+	err = cs_etm__prime_heap(etm);
+	if (err)
+		goto err_free_queues;
+
 	return 0;
 
 err_free_queues:
+	auxtrace_heap__free(&etm->heap);
 	cs_etm__free_queues(etm);
 err_free_metadata:
 	/* No need to check @metadata[j], free(NULL) is supported */

-- 
2.43.0

