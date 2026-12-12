Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047868;
	b=MD4m3PhN7HW3smbvWzdshMnNUzZYxwVnxZUNwlSmLEM3Ik70QyjJla+pNg1JPxB/aw1N
	 xyGXSvplwqTeL3GcFCV4E2K4byj3YXkf5wPN/GxXIShs+2hrJjxNCJmhr7ThJNcZxZuhE
	 Rmlr6n7OjKchnjXGrvvZuUba/91qeySoUV9DXf6IE8i/uVNj3FWHUdYaAAFpoT96/Y4WS
	 u3/9PzOCA2rCYjFQnS+hgmTUaFXmgSjjic+QXS1GzjkkcVL+e696il9ET6EoiBnZ/osEZ
	 nvTfbSgHXlQ9fXJhJFNf7GMFXgOYfgwAgEWwmgCOldr8bbSv+ERkegxmF5E1XZYXfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047868;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w4sondP5MH8euxs572Ok94zQi8GJjJ2+6HQcETRHXs0=;
	b=1K8bTkj9jshjaxLQnShGGJmnofhPtx+EdI/1Sb1t7XAST/5cH7LAw07LReorVvM05c2z
	 g/pVk4zN405KzVTrRyXN3xrAivk9FqaGfxzVOmjgLt8cvz0YiaQTRYMot9J3HCVmIfV7Z
	 lJNk8FNVbn76v4TUuoFqeBJV5mVT392XzVRs25bRebj104+Djnmx3a0JcZ+YVDy3M0dbX
	 pPH1OLFBJd1YOsVGkMPT84P38HeizNL5/h+CczJWlpqO+TMPQLoerzb47Wjb+a+/r9YPL
	 ExWqKHVE8XKKb3Pfd0cHltuT/7eRwR2R+pD4GUVtNUKiMW37HORSfpz2SShPxIiYMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nw8qzokr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80219606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 03:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nw8qzokr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82201F00936;
	Sat, 12 Dec 2026 03:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797047868;
	bh=w4sondP5MH8euxs572Ok94zQi8GJjJ2+6HQcETRHXs0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nw8qzokr2htGWWOgcJN5tvAmJT+S4aNoZKylAJWSlsgXIJpjLV4+s7YYfowe1812F
	 2nYCW44DSBWDbBoJo9/Vs+Wf3BuCMzMDH5z+UmRVBrCG3nmbK2sqtE2/FDcEmip/4K
	 t2THj9dVFYioxHsY2fT/fjqrYINK6LB8As8c+pZ/bdXNf9CmlrNrVK4cN/NESvfTq5
	 PPa+dnuFmw2ILwOSGJM6EAKyf5EGq4nySDePeB9eb7osd8hX29RAib0CsQokYpYo4A
	 4uNMUl9WjOkDDjypd/2pw0P+4sHqSzV36XMDa59wy2oGDfTwmABto/0fY/eCTqDZ4C
	 YtiSShSr0Ha/g==
Date: Fri, 11 Dec 2026 19:57:46 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Andi Kleen <ak@linux.intel.com>
Cc: acme@kernel.org, linux-perf-users@vger.kernel.org,
	Andi Kleen <ak@kernel.org>
Subject: Re: [PATCH v1] perf record: Don't request a callchain for user-only
 LBR call graphs
Message-ID: <axzGOgABGIPfk1-H@google.com>
References: <20261211045449.2690082-1-ak@linux.intel.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211045449.2690082-1-ak@linux.intel.com>

Hi Andi,

On Thu, Dec 10, 2026 at 08:54:49PM -0800, Andi Kleen wrote:
> From: Andi Kleen <ak@kernel.org>
> 
> perf record --call-graph lbr sets both PERF_SAMPLE_CALLCHAIN and an LBR
> call-stack PERF_SAMPLE_BRANCH_STACK. For a user-only event the recorded
> callchain is unused: resolve_lbr_callchain_sample() takes only the
> kernel part up to PERF_CONTEXT_USER and builds the user stack from the
> sample IP and the LBR, discarding the frame-pointer user stack the kernel
> walked at PMI time.
> 
> The callchain is also expensive. PERF_SAMPLE_CALLCHAIN is not in the
> large PEBS sample flags, so the kernel disables large PEBS and takes a
> PMI for every PEBS record, while PERF_SAMPLE_BRANCH_STACK alone can stay
> in large PEBS when the PEBS record contains the LBR (Architectural PEBS
> with ARCH_PEBS_LBR).
> 
> For a user-only (exclude_kernel) event, request only the branch stack.
> When reading, give such samples a one-entry PERF_CONTEXT_USER callchain
> and mark the evsel as having a callchain (synth_sample_type), so that
> perf report and perf script reconstruct the stack from the LBR as
> before. Events that include the kernel still record the callchain, as
> the kernel part must be captured at PMI time.

How about using --no-user-callchains to disable it explicitly?  For
user-only BRANCH_STACK events, it can turn off the SAMPLE_CALLCHAIN.
For normal events including kernels, it can exclude user callchains.

What do you think?

Thanks,
Namhyung

> 
> On Panther Lake (Architectural PEBS), instructions:upp with
> --call-graph lbr at ~1,000 samples/s:
> 
>                    PMIs/sample   cost per sample (core cycles, median)
>                    before after  before  after   change
>   P-core           1.00   0.016   1.00x  0.27x   -72.6%
>   E-core           1.00   0.012   1.00x  0.27x   -73.3%
> 
> The per-sample cost now matches -j any,u (within 2%).
> Reconstructed call stacks of a recursive test workload are identical.
> Data recorded this way shows no callchains with older perf versions.
> 
> Add a user-only case to the LBR shell test.
> 
> Signed-off-by: Andi Kleen <ak@kernel.org>
> ---
>  tools/perf/builtin-report.c          |  4 +++
>  tools/perf/tests/shell/record_lbr.sh | 42 +++++++++++++++++++++++++++
>  tools/perf/util/evsel.c              | 43 ++++++++++++++++++++++++++++
>  tools/perf/util/evsel.h              | 19 ++++++++++++
>  tools/perf/util/intel-pt.c           |  4 ++-
>  5 files changed, 111 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/perf/builtin-report.c b/tools/perf/builtin-report.c
> index 8ca54463a84b..b907514ab056 100644
> --- a/tools/perf/builtin-report.c
> +++ b/tools/perf/builtin-report.c
> @@ -380,6 +380,10 @@ static int report__setup_sample_type(struct report *rep)
>  	     !session->itrace_synth_opts->set))
>  		sample_type |= PERF_SAMPLE_CALLCHAIN;
>  
> +	/* e.g. a user-only LBR call stack recorded without a callchain */
> +	evlist__for_each_entry(session->evlist, evsel)
> +		sample_type |= evsel->synth_sample_type & PERF_SAMPLE_CALLCHAIN;
> +
>  	if (session->itrace_synth_opts->last_branch ||
>  	    session->itrace_synth_opts->add_last_branch)
>  		sample_type |= PERF_SAMPLE_BRANCH_STACK;
> diff --git a/tools/perf/tests/shell/record_lbr.sh b/tools/perf/tests/shell/record_lbr.sh
> index 58a332af67b3..24976a4b1fce 100755
> --- a/tools/perf/tests/shell/record_lbr.sh
> +++ b/tools/perf/tests/shell/record_lbr.sh
> @@ -69,6 +69,47 @@ lbr_callgraph_test() {
>    echo "$test [Success]"
>  }
>  
> +# A user-only event records only the LBR call stack (no kernel callchain);
> +# the callchain must still be reconstructed: test_loop is called from thfunc.
> +check_lbr_user_callgraph() {
> +  # Verify PERF_SAMPLE_CALLCHAIN (0x20) is not set in the recorded sample_type
> +  if perf evlist -v -i "${perfdata}" 2>&1 | grep -q 'CALLCHAIN'
> +  then
> +    return 1
> +  fi
> +  perf report --stdio -i "${perfdata}" > "${perfdata}".txt 2>&1 || return 1
> +  grep -q -w thfunc "${perfdata}".txt || return 1
> +  perf script -i "${perfdata}" -F ip,sym > "${perfdata}".txt 2>&1 || return 1
> +  grep -A1 -w test_loop "${perfdata}".txt | grep -q -w thfunc
> +}
> +
> +lbr_user_callgraph_test() {
> +  test="LBR user-only callgraph"
> +
> +  echo "$test"
> +  set +e
> +  perf_record_with_retry "${perfdata}" "check_lbr_user_callgraph" "perf test -w thloop" \
> +    -e cycles:u --call-graph lbr
> +  local ret=$?
> +  set -e
> +
> +  if [ $ret -eq 2 ]; then
> +    echo "$test [Failed support missing]"
> +    if [ $err -eq 0 ]
> +    then
> +      err=2
> +    fi
> +    return
> +  elif [ $ret -eq 1 ]; then
> +    head -40 "${perfdata}".txt
> +    echo "$test [Failed missing callchain]"
> +    err=1
> +    return
> +  fi
> +
> +  echo "$test [Success]"
> +}
> +
>  check_lbr_samples() {
>    local out
>    out=$(perf report -D -i "${perfdata}" 2> /dev/null | grep -A1 'PERF_RECORD_SAMPLE')
> @@ -137,6 +178,7 @@ parallel_lbr_test() {
>  }
>  
>  lbr_callgraph_test
> +lbr_user_callgraph_test
>  
>  # Sequential
>  lbr_test "-b" "any branch" 2
> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index 72f34098e1e5..50242ed7f363 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -467,6 +467,8 @@ static void evsel__init(struct evsel *evsel,
>  	perf_evsel__object.init(evsel);
>  	evsel->sample_size = __evsel__sample_size(attr->sample_type);
>  	evsel__calc_id_pos(evsel);
> +	if (evsel__lbr_callstack_without_callchain(evsel))
> +		evsel->synth_sample_type |= PERF_SAMPLE_CALLCHAIN;
>  	evsel->cmdline_group_boundary = false;
>  	evsel->per_pkg_mask  = NULL;
>  	evsel->collect_stat  = false;
> @@ -1120,6 +1122,19 @@ static void __evsel__config_callchain(struct evsel *evsel, const struct record_o
>  							PERF_SAMPLE_BRANCH_NO_CYCLES |
>  							PERF_SAMPLE_BRANCH_NO_FLAGS |
>  							PERF_SAMPLE_BRANCH_HW_INDEX;
> +				/*
> +				 * For a user-only event the callchain is built from
> +				 * the sample IP and the LBR call stack (see
> +				 * resolve_lbr_callchain_sample()); a kernel callchain
> +				 * would only add the frame-pointer user stack that is
> +				 * discarded, and it prevents large PEBS, forcing a PMI
> +				 * per sample. Request only the branch stack unless
> +				 * user callchains are excluded.
> +				 */
> +				if (attr->exclude_kernel && !attr->exclude_callchain_user) {
> +					evsel__reset_sample_bit(evsel, CALLCHAIN);
> +					evsel->synth_sample_type |= PERF_SAMPLE_CALLCHAIN;
> +				}
>  			}
>  		} else
>  			 pr_warning("Cannot use LBR callstack with branch stack. "
> @@ -1815,11 +1830,23 @@ void evsel__config(struct evsel *evsel, const struct record_opts *opts,
>  	if (opts->all_user) {
>  		attr->exclude_kernel = 1;
>  		attr->exclude_user   = 0;
> +		if ((attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
> +		    (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
> +		    !attr->exclude_callchain_user) {
> +			evsel__reset_sample_bit(evsel, CALLCHAIN);
> +			evsel->synth_sample_type |= PERF_SAMPLE_CALLCHAIN;
> +		}
>  	}
>  
>  	if (opts->all_kernel) {
>  		attr->exclude_kernel = 0;
>  		attr->exclude_user   = 1;
> +		if ((attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
> +		    (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
> +		    (evsel->synth_sample_type & PERF_SAMPLE_CALLCHAIN)) {
> +			evsel__set_sample_bit(evsel, CALLCHAIN);
> +			evsel->synth_sample_type &= ~PERF_SAMPLE_CALLCHAIN;
> +		}
>  	}
>  
>  	if (evsel->core.pmu_cpus || evsel->unit)
> @@ -3722,6 +3749,22 @@ int __evsel__parse_sample(struct evsel *evsel, union perf_event *event,
>  			OVERFLOW_CHECK(array, sz, max_size);
>  			array = (void *)array + sz;
>  		}
> +
> +		/*
> +		 * A user-only LBR call stack recorded without a callchain: give
> +		 * the sample a user-context callchain so that
> +		 * resolve_lbr_callchain_sample() builds the stack from the IP
> +		 * and the LBR entries, as when a callchain was recorded.
> +		 */
> +		if (evsel__lbr_callstack_without_callchain(evsel) &&
> +		    data->branch_stack->nr > 0) {
> +			static struct {
> +				u64 nr;
> +				u64 ips[1];
> +			} user_callchain = { .nr = 1, .ips = { PERF_CONTEXT_USER } };
> +
> +			data->callchain = (struct ip_callchain *)&user_callchain;
> +		}
>  	}
>  
>  	if (type & PERF_SAMPLE_REGS_USER) {
> diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
> index 53f3641b66e1..58f5e193073b 100644
> --- a/tools/perf/util/evsel.h
> +++ b/tools/perf/util/evsel.h
> @@ -559,6 +559,25 @@ static inline bool evsel__has_branch_callstack(const struct evsel *evsel)
>  	return evsel->core.attr.branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK;
>  }
>  
> +/*
> + * perf record --call-graph lbr on a user-only event records the LBR call
> + * stack without PERF_SAMPLE_CALLCHAIN, so that large PEBS stays enabled; the
> + * callchain is synthesized from the sample IP and the LBR when parsing.
> + */
> +static inline bool evsel__lbr_callstack_without_callchain(const struct evsel *evsel)
> +{
> +	const struct perf_event_attr *attr = &evsel->core.attr;
> +
> +	return (attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
> +	       !(attr->sample_type & PERF_SAMPLE_CALLCHAIN) &&
> +	       (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
> +	       (attr->branch_sample_type & PERF_SAMPLE_BRANCH_USER) &&
> +	       !(attr->branch_sample_type & (PERF_SAMPLE_BRANCH_KERNEL |
> +					     PERF_SAMPLE_BRANCH_HV)) &&
> +	       attr->exclude_kernel &&
> +	       !attr->exclude_callchain_user;
> +}
> +
>  static inline bool evsel__has_branch_hw_idx(const struct evsel *evsel)
>  {
>  	return evsel->core.attr.branch_sample_type & PERF_SAMPLE_BRANCH_HW_INDEX;
> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index 9b7d315ca391..67d40c9edf73 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -2587,7 +2587,9 @@ static int intel_pt_do_synth_pebs_sample(struct intel_pt_queue *ptq, struct evse
>  	}
>  
>  	ret = intel_pt_deliver_synth_event(pt, event, &sample,
> -					   sample_type | evsel->synth_sample_type);
> +					   sample_type |
> +					   (sample.callchain ? evsel->synth_sample_type :
> +					    (evsel->synth_sample_type & ~PERF_SAMPLE_CALLCHAIN)));
>  	perf_sample__exit(&sample);
>  	return ret;
>  }
> -- 
> 2.56.0
> 
