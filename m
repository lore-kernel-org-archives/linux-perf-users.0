Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665569;
	b=tCbiVHQBz3CjFyAGDKjkYfEz7SemnX2v5pDAvZuIdRaOlBmaolw822et0KnrtJSwPVY5
	 zy4AkwMwGdDKpEJcMtzdrSvQ+sFdfqdLdOjgvM8ECGgoKV/WwN/UM8WlK7ru2rGP83iCM
	 nS/ZiG+2nbDMLnqtuStfsKfH2LLOIXsBSB7n+XxjflYXgEAIQkrXlJ0XLJnkdGXxG+iaz
	 hChJvhIoQkjPbcBlzfL/JO2YGwDDIpS4fzO11ounvt0ANoHKxfwfeL30CfB158rPekB/q
	 zfvEmgI2n8gwMyLvf/hh1OqzMksWmNSuY1CiDuu7iggxrxgB2SzV/q8gVFw7a3jCKtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QLYNTLwaY4vM3zOvl91aZ7o+vH01C4RriMunE1/dnOM=;
	b=hc+KKufeMjqzNH7eYl1dPSlMM4WdYryEwZt1mxqRQCOGkiu1dd5b7X5/AMlzinaB3MzJ
	 jszZeqYC23nRB2Ehs2v+uSOCCpPYmIi2nXjUE4m/PePEfcu/mTb+olQU0FssH6KUW8Mr6
	 aw0cFqzY9ikHpngpM6c8riVyzqbXWLLl23dWlgJbh8gNDQ+PpMVxLDwa0rDmYV+UJHKSL
	 J89Rs6WyI3mvoXKCfV5YgT+OOHenFHQiQc0HaqJczXEOQLLwwYRO5M1WTSmtxHPxTWSLW
	 Rp1XEK4wwdC1oFNpyWMuRYEir2yIDG0G09etRZeA75b8sm0C9dO0qy806EDoS1cwbug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLURbjMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2D1606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLURbjMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ABAB1F00936;
	Mon,  7 Dec 2026 17:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665569;
	bh=QLYNTLwaY4vM3zOvl91aZ7o+vH01C4RriMunE1/dnOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLURbjMNrjapTSNgRu4CH6NZ7vExlqQkwlO05fWYz/93Hag/qOYmCuDTE/nMN1S9/
	 tm8XUchSV6NTgFozKATXZL6nPSIhZyrnJGy3ZXy6H0JgXjICaM3fohuaUDomp2PS8j
	 CUcpIouYtgvMAnKR56GfnnzhaKIPPavqbwUMfHHB2AtcgumnUS6Uz6Tpyae0w55SVc
	 rXQJIHe/JohfIOhUZ/e0edpOf9jwgCdV/h4fRAFHkLDTKicewRz85MiWCy7VcLXNbN
	 xlqkrjiv80o/tFOq/z+YLblDN/FMnYUjWwDF1EEb547omzeAFW90XZi/iGK5+g9cE/
	 CW6GHL+KAWbTg==
Message-ID: <sashiko-outbox-254645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] perf python: Add perfetto script to open
 profiles in the Perfetto UI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207161601.1483420-4-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
 <20261207161601.1483420-4-lalitmaganti@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:46:08 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] perf python: convert() truncates and main() blindly unlinks
  output file
- [Medium] perf python: TraceRequestHandler.do_GET() buffers entire
  trace in RAM
- [Medium] perf python: _update_names() leaves stale process comm and
  drops reused PIDs
- [Medium] perf python: TraceServer serves predictable URL without
  Origin validation
- [Low] perf python: PerfettoWriter.finish() builds ProcessTree with
  O(N^2) bytes
- [Low] perf python: open_in_ui() leaves bind OSError and
  KeyboardInterrupt unhandled
- [Low] perf python: single-threaded TraceServer lacks per-connection
  socket timeout
--

commit 8ddb7f988eeae73e93a39ac140bc40608cfc77ad
Author: Lalit Maganti <lalitmaganti@gmail.com>

perf python: Add perfetto script to open profiles in the Perfetto UI

This commit adds tools/perf/python/perfetto.py to convert perf.data
samples into a Perfetto StackSample trace and serve it on localhost for
the Perfetto UI, along with a shell test.

> diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
> new file mode 100755
> index 0000000000000..1fae760ed2815
> --- /dev/null
> +++ b/tools/perf/python/perfetto.py

[ ... ]

> +    def _update_names(self, pid: int, tid: int) -> None:
> +        """Records the current comm of the sampled thread and its proces=
s."""
> +        assert self.session is not None
> +        for task in (tid, pid) if pid not in self.threads else (tid,):
> +            thread =3D self.session.find_thread(pid, task)
> +            comm =3D thread.comm() if thread is not None else None
> +            if comm is not None:
> +                self.threads[task] =3D (pid, comm)

[Severity: Medium]
Can gating the leader lookup on pid not in self.threads leave stale
process names or drop ProcessTree.Process entries?

thread__new() initializes every thread's comm to ":%d", so thread.comm()
is never None even before PERF_RECORD_COMM is processed.  If a process
leader is recorded with its placeholder or pre-exec comm and later
samples only hit worker threads, self.threads[pid] is never refreshed
and finish() emits the stale process name.

Likewise, if a previously sampled worker TID exits and is reused as the
PID of a new process whose worker threads are sampled, self.threads[pid]
still holds the old (old_pid, comm), so finish() skips its
ProcessTree.Process entry because tid =3D=3D pid is False.  On the first
sample of a main thread (tid =3D=3D pid), (tid, pid) also looks up the same
thread twice.

[ ... ]

> +        tree =3D b''
> +        for tid, (pid, comm) in self.threads.items():
> +            if tid =3D=3D pid:
> +                tree +=3D bytes_field(ProcessTreeField.PROCESSES,
> +                                    varint_field(ProcessField.PID, pid) +
> +                                    string_field(ProcessField.CMDLINE, c=
omm) +
> +                                    varint_field(ProcessField.CMDLINE_IS=
_COMM, True))
> +            tree +=3D bytes_field(ProcessTreeField.THREADS,
> +                                varint_field(ThreadField.TID, tid) +
> +                                string_field(ThreadField.NAME, comm) +
> +                                varint_field(ThreadField.TGID, pid))

[Severity: Low]
Will repeated +=3D on immutable bytes make finish() O(N^2) on recordings
with many threads?  Each concatenation reallocates and copies the whole
buffer, which can stall conversion on system-wide recordings; using a
bytearray here (as Sequence.pending already does) keeps it linear.

[ ... ]

> +class TraceServer(http.server.HTTPServer):
> +    """A HTTP server that serves a single trace file to the Perfetto UI.=
"""
> +
> +    def __init__(self, trace_path: str, origin: str) -> None:
> +        super().__init__(('127.0.0.1', UI_FETCH_PORT), TraceRequestHandl=
er)
> +        self.trace_path =3D trace_path
> +        self.trace_url_path =3D '/' + urllib.parse.quote(os.path.basenam=
e(trace_path))
> +        self.origin =3D origin
> +        self.served =3D False

[Severity: Low]
Can a single stalled TCP connection to 127.0.0.1:9001 hang open_in_ui()
indefinitely?  TraceServer is single-threaded and TraceRequestHandler
inherits timeout =3D None from StreamRequestHandler, so an idle client
connection (such as a browser speculative preconnect or another local
process) blocks handle_request() forever and prevents the Perfetto UI
from fetching the trace.  Setting a finite timeout on
TraceRequestHandler or using http.server.ThreadingHTTPServer avoids
this.

> +
> +
> +class TraceRequestHandler(http.server.BaseHTTPRequestHandler):
> +    """Serves the trace of a TraceServer and nothing else."""
> +    server: TraceServer
> +
> +    def do_GET(self) -> None:  # pylint: disable=3Dinvalid-name
> +        """Serves the trace file if that is what was requested."""
> +        if self.path !=3D self.server.trace_url_path:
> +            self.send_error(http.HTTPStatus.NOT_FOUND)
> +            return

[Severity: Medium]
Should do_GET() validate the Origin header and use a random token in
trace_url_path?  The default URL path is the predictable /perf.pftrace
on fixed port 9001, and Access-Control-Allow-Origin only stops browser
JS from reading the response body.

On a multi-user host, any local unprivileged user can fetch the trace
directly (exposing kernel symbols, PIDs, and callstacks from a 0600
perf.data), and any untrusted webpage open in the browser can issue a
simple cross-origin GET that sets self.server.served =3D True and shuts
down the server before the Perfetto UI fetches it.  Adding a random
token to trace_url_path (as tools/perf/python/gecko.py does) and
checking the Origin header against self.server.origin closes both gaps.

> +        with open(self.server.trace_path, 'rb') as trace:
> +            data =3D trace.read()
> +        self.send_response(http.HTTPStatus.OK)
> +        self.send_header('Content-Type', 'application/octet-stream')
> +        self.send_header('Content-Length', str(len(data)))
> +        self.send_header('Access-Control-Allow-Origin', self.server.orig=
in)
> +        self.send_header('Cache-Control', 'no-cache')
> +        self.end_headers()
> +        self.wfile.write(data)
> +        self.server.served =3D True

[Severity: Medium]
Does trace.read() defeat the streaming memory bound by loading the
entire trace into RAM at once?  At the same time, main() keeps the
PerfettoWriter instance and all its interning tables alive for the
duration of open_in_ui(), which can OOM on large profiles.

Using os.fstat(trace.fileno()).st_size for Content-Length, streaming
with shutil.copyfileobj(trace, self.wfile), and releasing writer (or
returning only the counts from convert()) before open_in_ui() keeps
serving memory bounded.

[ ... ]

> +def open_in_ui(trace_path: str, origin: str) -> None:
> +    """Serves the trace on localhost until the Perfetto UI has fetched i=
t."""
> +    TraceServer.allow_reuse_address =3D True
> +    with TraceServer(trace_path, origin) as server:
> +        trace_url =3D f'http://127.0.0.1:{UI_FETCH_PORT}{server.trace_ur=
l_path}'
> +        url =3D f'{origin}/#!/?url=3D{urllib.parse.quote(trace_url, safe=
=3D"")}'
> +        if not webbrowser.open(url):
> +            print('No web browser found. If this machine is remote, forw=
ard the port with\n'
> +                  f'  ssh -L {UI_FETCH_PORT}:127.0.0.1:{UI_FETCH_PORT} <=
this machine>')
> +        print(f'Waiting for the Perfetto UI to fetch the trace, open:\n =
 {url}')
> +        while not server.served:
> +            server.handle_request()

[Severity: Low]
Should open_in_ui() or main() handle OSError and KeyboardInterrupt?
When port 9001 is already bound (for example by trace_processor_shell
--httpd) or the user presses Ctrl-C while waiting for the browser, the
script exits with an unhandled Python traceback instead of a clean
message or exit.

[ ... ]

> +    try:
> +        writer =3D convert(args.input, args.output)
> +    except (OSError, TypeError, ValueError) as err:
> +        # The perf module reports events it cannot handle as TypeError or
> +        # ValueError. Do not leave a truncated trace behind.
> +        print(f'Failed to convert {args.input}: {err}', file=3Dsys.stder=
r)
> +        if os.path.exists(args.output):
> +            os.unlink(args.output)
> +        return 1

[Severity: Medium]
Can convert() and this error handler clobber or unlink files that should
not be touched?

convert() calls open(output_path, 'wb') before perf.data(input_path), so
a missing or unreadable input immediately truncates any existing trace
at args.output and main() then deletes it.  Because os.unlink() also
runs unconditionally on any OSError without checking whether convert()
created a regular file, passing a read-only file deletes it after
open() raises PermissionError, passing a directory raises a second
uncaught IsADirectoryError, and passing /dev/null as root unlinks the
device node on conversion failure.  Also, when writer.nr_samples =3D=3D 0,
main() returns 1 while leaving an empty 0-byte output file behind.

Opening perf.data(input_path) and perf.session() before opening
output_path, and only unlinking a regular file opened by convert() (or
writing to a temporary file and replacing on success), avoids these
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207161601.1483=
420-1-lalitmaganti@gmail.com?part=3D3
