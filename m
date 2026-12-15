Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377457;
	b=YJ2ndHx2VTMNgadicREsKzhK+O1bPhkiV8LVk1Vm0Q3tRXJF5mpXHZ+W5yHQrK6aW6vb
	 rsdrUof0JMu62MIbNw6yxLYfsEU0Mnr/nxv7V/uHulCUek136IY/hQ5LJDxtsTum8fa7h
	 R69x3cG3BeaDE4kTy5WByeOv0ZSYIL8DNyTHkot6eRIIkiIa4bvf2CMUiNUMQxMQh6kAA
	 3+a39LV0oKd6J/kvzdtYoj7zZZAb0Ejhi7qxKcKGthOUEZqllGh02GV1FNtjN0kdfYUOO
	 kv3SrhTKErlemT/mkxbxlHKlMsLLjk8sindYgVyO6fCL6QUddnmcd6E6uI+5gytjNlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KrG9fXhewPAnsIi0aMnzWVmNSKcGbgADYYwxJ5nMudE=;
	b=zo137qrzHOi3p+U2xQ5dTv1jgjbL1/K5JzMoKDCWhvnUrd7quCrPWH+Bd9Oi5U1Ga5nD
	 y9GTeVqtzpA4j6ATeBu0k8mEhQPLQu3awrpJWytpvCNgxx28Zv6BbpRnrx3TqK/6/3J6b
	 FS2wAhAajeFA8BpMFODjsDnUTyCn72snBU8MQynSxr3Cx6QzXjIjeEwyDUHqzzT/aWqAz
	 EyMKAoKkJe4TucJb4RsgfdF/jeW34smLRO3Z8FHjdri3nVg/PJo+LeHNbAXGtoNvTBlH0
	 JXT3b7Ky0XAUGHP/Qt9LM6VwYiH4hYar2FoJdh2JuZ20yvJJzLFQq+SCadddTCpqWRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWqI0qk6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720FB606A324;
	Tue, 15 Dec 2026 23:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWqI0qk6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797377457;
	b=GxgjsL0P/yII8Y6g4CNqAvEy4EOg3Osw17bvH//e4o1RFle+sbIAq6mW1NDeZLINf/Xf
	 vHC76p8/GupCUBVTkjqUjdt4oJDpcJ1fQ37PxwN1x53+Xi2p8bOMrFLxbOtafcW6ReQ0d
	 tCrWZzwEsjv3ZiCasp5mJxNQDkpmk0tcieEydPcvlxJfkHfLi6aDLI3vyMELgIFJ0+BAa
	 HBidjmHV4eyzh+LFVOnjSDL7D3P5nl/Pwm4LmHeEeRtnIMTK5wKbdgO/iv/q1YWkOml39
	 KcLXRFg525+gK5r8pxK10nlZtap03NDw/uIyK77yJZV1jieZhIvJo6ZJ6T4VBUah1DQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797377457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KrG9fXhewPAnsIi0aMnzWVmNSKcGbgADYYwxJ5nMudE=;
	b=CXLsE61oz3JtPYPY71U1vQ+bJl6vBlBgI30oiqnpVaf7vUicNySbROTCjkmX+rkw0Ei5
	 tEbxytciFrZphnkM7smHAQotPkjNkDjBnS+bkSekqOvOXMtrAujvyM2RXxDlhZox1Y1Ts
	 MJMlh9+Qm9HIIjLwO65Eazlk0GzS5eZ6QtbKX98kOeBoSeRKml2yG+VQvfzz6MfvOTEWN
	 tfq8Q7RRrY0PqPquZtHzXkd1FvXxnNrMkFb8M4fV+HyX2NZGujx7eEXQ2CQ3CcvQk/gpv
	 +vp3g6in/qha0mXSTJCcY8A0L12TjAa1QjJBDs0wiva3CauFpLcSjSPy8z7MEH9DaCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BC6C1F01564;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377457;
	bh=KrG9fXhewPAnsIi0aMnzWVmNSKcGbgADYYwxJ5nMudE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VWqI0qk6wTOSVfLrJhUpZYYHiIpHhni7QU4xgV8FJNnQz5O2KbslBSzPl/gl9syLG
	 WMsvGeS16MJgvnc0yicj+WLklYdkaR8TprweK9PNTpKS/fj/yHFCrsgWLSNBlSs87l
	 tuN2/PF/Y1Gcr9hKEKJ3C16+Cp1sbrLCcKdXrLNb6kpI8DMF6a7qNK4qVez3fA8FFq
	 JjRo7iF67VvQoscA69Ce9h1utSvgseGUwLKRD8HXnxgz8A46vv4uoi6QyS3DCDXd74
	 G5UL59yYm0BiNFAFsDYGBIyBsBmO5PRkH9UvuaKTKIo2zHiL7aunps1RltpkKfqBzk
	 eZ8Mx/dqbgh4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09D5A543C6;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
From: Colton Pawielski via B4 Relay <devnull+colton.pawielski.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 23:30:56 +0000
Subject: [PATCH 1/6] sh: fpu: Decode the source register of fcnvds
 correctly
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-upstream-sh-fpu-emu-v1-1-1700e70bfe12@gmail.com>
References: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
In-Reply-To: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
To: linux-sh@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>, 
 Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 Colton Pawielski <colton.pawielski@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797377455; l=2139;
 i=colton.pawielski@gmail.com; s=20261021; h=from:subject:message-id;
 bh=bE5qx5le82qOC6ftZE4gf9M9ivrfSMsTiugm33liBZ8=;
 b=YvNyK+odna6sGYctC0Fa9QMeTW0o0+X1sNtz9msXci+zKFhQRFJCz2vRhKgmzuUAmdnGnfgRl
 rLLG1Tgk+5UCcBiN4+7ul6gyioj7xadGOGf/icYZlYW8/infTh4yRpn
X-Developer-Key: i=colton.pawielski@gmail.com; a=ed25519;
 pk=QFoKkkRiV70QY509+evUr/DtmgPqjU3fLV0TaScMuE4=
X-Endpoint-Received: by B4 Relay for colton.pawielski@gmail.com/20261021
 with auth_id=1266
X-Original-From: Colton Pawielski <colton.pawielski@gmail.com>
Reply-To: colton.pawielski@gmail.com
Content-Transfer-Encoding: 7bit

From: Colton Pawielski <colton.pawielski@gmail.com>

fcnvds DRm,FPUL is encoded as 1111 mmm0 1011 1101: bits 8-11 hold the
FR number of the even register that starts DRm. ieee_fpe_handler()
masks that field with 0x7, so for DR8, DR10, DR12 and DR14 it reads
DR0, DR2, DR4 and DR6 instead.

When a subnormal in DR8 or above raises the FPU error exception, the
handler then looks at the wrong register. If that register holds a
normal number, infinity or NaN, the instruction is not emulated and
the task gets SIGFPE. If it holds a zero or a subnormal, the handler
converts the wrong value and leaves FPUL and the FPSCR flags wrong.
Compiled code hits this whenever gcc picks DR8 or above for the
operand, e.g. "fcnvds dr8,fpul" on 0x0000000000000001 with a normal
number in DR0 kills the task.

Use the full four-bit field. Also match the opcode exactly: the
0xf0bd mask accepted any instruction with those bits set, such as
ftrv (0xf1fd), as fcnvds.

Tested on an SH7751R (I-O DATA LANDISK): fcnvds of a subnormal from
each of DR0..DR14 now gives +0.0 in FPUL with the inexact and
underflow flags set, where DR8..DR14 previously raised SIGFPE.

Fixes: 0f6dee232f84 ("sh: fcnvds fix with denormalized numbers on SH-4 FPU.")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
---
 arch/sh/kernel/cpu/sh4/fpu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/sh/kernel/cpu/sh4/fpu.c b/arch/sh/kernel/cpu/sh4/fpu.c
index 03ffd8cdf5424478a0840ad2f0903d4a318afa80..e488cd5f2362bb5c723c1d828e34ab668aaee321 100644
--- a/arch/sh/kernel/cpu/sh4/fpu.c
+++ b/arch/sh/kernel/cpu/sh4/fpu.c
@@ -358,13 +358,13 @@ static int ieee_fpe_handler(struct pt_regs *regs)
 
 		regs->pc = nextpc;
 		return 1;
-	} else if ((finsn & 0xf0bd) == 0xf0bd) {
+	} else if ((finsn & 0xf1ff) == 0xf0bd) {
 		/* fcnvds - double to single precision convert */
 		struct task_struct *tsk = current;
 		int m;
 		unsigned int hx;
 
-		m = (finsn >> 8) & 0x7;
+		m = (finsn >> 8) & 0xf;
 		hx = tsk->thread.xstate->hardfpu.fp_regs[m];
 
 		if ((tsk->thread.xstate->hardfpu.fpscr & FPSCR_CAUSE_ERROR)

-- 
2.47.3


