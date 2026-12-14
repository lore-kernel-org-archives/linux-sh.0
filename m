Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274109;
	b=dwut5oXb6vcmZnZtVcYuh6TI2Qx+/KPEWb4F3rN8npbx3QaZI9P5FfSCw8xyTidsUEKS
	 VLlFidDIhqovezdpJ/iRqDT90f5XthLsYqFkypb3w8vrm3tHalsAfdhUscgGQ9hY1b3Hm
	 k1JgwpD2s9eIGZ2/t61sdONXiqIXg9SVsH/ZID8ulE2icU708Urdnz5jMU1EfFTQCZOTl
	 hcZglnpEH5UtRqqF2auRzKtYWAGXkD/TQSQP1SLO4R1UrbpSQ9AHEdT2BJ7kiKQ6EPsJx
	 IKoYXFx0Hl6vmWZ9y5umm924XodArCNwyFOiIyf55BL2FPf4NeHbKaYKGXxN+Ec6O2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274109;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	b=Ra/OdjaMwu6e9yTElpLEuJEZ9FoSlGHDZW6nzN7IElAD2zlDFJj2pwNt1u6bEuktwzoJ
	 tZtx6qbun647sjQLvMkk0AGOCJsjRM3sXFj5CvrQiuQHz+KhSOuPG9RCHVKVM7geQSeWL
	 FdkQ/0LttUFfzeFeNYP9xcpljt84CIr9b1w1edg2K8ZlhmF6Kp9LOBx1woe/r+uNxXvOd
	 S3CpIe5fcCOK7ey/EAsh97vd8u3lWSqsHzyjT6PdG82lCgoua3dOnoXtSz2RAfIn9mXa+
	 1RmfB98NJFcCkD0njknSt4vafyGCP3lkGpcGds9HDLMiroo2JMuL31pqU37lIPUdwyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22144606A331
	for <linux-sh@vger.kernel.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F228B1F01571
	for <linux-sh@vger.kernel.org>; Mon, 14 Dec 2026 18:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274109;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CCjU9r9HWUlgoAcWQWBQkY6dc2qsaCODsDOngI57kllvo/dZ7Rcbd6uaNo45Ootjx
	 oEqnmKOeQ0k4uq8sWGBjlRX5RgQzxTgMxcnnj/+6fLzIhIGOjsadKHoIusfD9qk5LD
	 6vlNfCZBcESWxV5YDqwrnVQ99KyYBTp/bO7W4a/1q2h17ZcyH/0be3W+dPSyHfK1UP
	 bIyVocxdAJW+COskXB6DlEGFbdSnb+S+1tk6Y1DP9DwQZ1+KxWsmw3vzSTNjyw9Dh0
	 5etPWKsA9yi3oNkU/N0RpZf8X4b+4fOjfCye47Nm/H2aqjn5UZdT0ArRw0Q2j6YVyZ
	 rogpsybvGhq3Q==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f22a8515eso305215885a.2
        for <linux-sh@vger.kernel.org>; Mon, 14 Dec 2026 10:48:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVdYPVq9P5rHr0aKD4GGXEQAWQJZloe4q/ZtUB8kfXedMqu4+sep9yc5tfr4Z08RwmCjNse4NBSQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9N5ZpB+0IQIcJnLLaDUbPZCnKgU6UfPQiO9D4xLZ9lICVmL1ls
	3BnVcfPq5Dqx3dNtqsE0//DGi+W6RFqYi0+/2sXNxIEamLkVOzmxEgr6Aig+kciU6wKVv8K8I37
	QxRvjm5ZEnLpZHJoiR0/77Kx9Q1Nu7mU=
X-Received: by 2002:a05:620a:470d:b0:944:dbd:8253 with SMTP id
 af79cd13be357-94afdeb2f9dmr1534340785a.59.1797274107442; Mon, 14 Dec 2026
 10:48:27 -0800 (PST)
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
In-Reply-To: <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 10:48:15 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Gm-Features: Aa3M54ox9IkJoEbD2MuokoXFheEUfWjK0Ri2gVGrjvuR0lQMuXEWo_VUAoc42pM
Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, rostedt@goodmis.org
Cc: mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, 
	david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> Hi Masami,
>
> Could you please review this version?
>
> Hi Steven,
>
> How should we proceed from here? We are already at 7.4-rc6. Shall
> we add this to linux-next soon?

Hi Steven and Masami,

Could you please share your thoughts on the plan for this work? If we
decide to delay the set, maybe we should land some of these
s/inline/__always_inline/ changes soon?

Thanks,
Song
