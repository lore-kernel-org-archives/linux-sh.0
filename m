Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622513;
	b=x+q+uigYRzrp4I2tUfooQ7XMUWVuZfn9JZ7ZJ5qfP0/TwXSfrSVayqa9FaxC7+IMtW+Q
	 PQITmsQ4x1wIBXEpFqPUSsp3d698JJS8jTT9vN46U5qehHYLueASIf8DxqAhcgm7jp9R6
	 QBRcGqaRZOfbG3jc9EAItIbgJoITFjabtHargaZymrOX+i8YY9YQx2G180BqHM9TxuvJk
	 enSisry6T6W5CH+/5RVFEer12PU+wE6a1g7bhm6IIZ2Mjr9+AK3VC/AWlFlq/fRFr9MNX
	 Lyln+r/KaWEkyZIJ9rPdSxDIMYELCihF7/S5wU9kwGl8DlYlvf0g9pOIKZkvfe+3p2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UHM+FXtwKfEqivpHuB/5dd2OSbIGTM3JINwcYI7ajV8=;
	b=GIPzuNU00+O2IqwNIdZKbLAskhDv13sBIr8KMPr9crYXvBuRE6Glk2Jj/VxXCjgnB9GM
	 Qba5e7Fm5/dsjyseawoY2cvApcTM94khPD3Q0OSzge2iJodQSdF24SnMFXsNCiP2xSHiw
	 lHHZVQ80ccNE2ZeC/MCfDomBlrZ5BBAO9Kq69m7z6FwzfAM0cQuMhFcRmXP4b2CidCF84
	 MtMUi8qbbuq1BSe6GrT24sUmwJrYHWlp5U+KE5iolOW3KytEpEg4M+U5xHyOva015CHes
	 BPQO+cBxvbk7M0hmsBz288XKYGCZt39LflVfKsNgn5nriPZRtFi0J5xlVdo+zM/dfhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrkVt2oh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB13606A338;
	Fri, 18 Dec 2026 19:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrkVt2oh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB451F000D9;
	Fri, 18 Dec 2026 19:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622513;
	bh=UHM+FXtwKfEqivpHuB/5dd2OSbIGTM3JINwcYI7ajV8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VrkVt2ohux01JweEsZe2AdVvwFvpWiF++eYvMjZ6Lq6PkDO9FXuRjcL9Ql0zGZ7W+
	 66/oKF3W/+p4pi7YFRvf9KTM89c40MTlIJP/E8+1fi7kcHef379DNttzy5m2bwx620
	 5bWhIfYOdDtYbKRTgf5aj6ZicZbOcy96n60oAeCqsE+cX9ntY3zK8DAlfH8GxBD8+G
	 YcorOE+wtMkXJdTiyTsQfHR/SZtsYY3StWzaZ/eQ+SoG9OK/01KmNBEe7KkhJHyJQP
	 fr5xsB2cwqupqhZaOBchySq/imIpViW7at8WU30HwZ2kklCiQXbScmRPkoVOxMtMbs
	 /u1Dy/OZ1Ot9A==
Date: Fri, 18 Dec 2026 11:35:13 -0800
From: Kees Cook <kees@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Yoshinori Sato <yoshinori.sato@nifty.com>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Peter Xu <peterx@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-sh@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sh: mm: fix double mmap_lock release on SIGBUS and
 SIGSEGV faults
Message-ID: <1797493570.7420a4e8dca9b8d3@kernel.org>
References: <20260928001937.12793-1-kmehltretter@gmail.com>
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260928001937.12793-1-kmehltretter@gmail.com>

On Mon, Sep 28, 2026 at 02:19:37AM +0200, Karl Mehltretter wrote:
> Drop the release from do_sigbus(), whose only caller is
> mm_fault_error(), and use bad_area_nosemaphore() for VM_FAULT_SIGSEGV.

I ran into this one, too: execve() of a truncated ELF image hangs on sh,
which I found with some new KUnit tests for the ELF loader. With this
change, they pass (under QEMU).

Tested-by: Kees Cook <kees@kernel.org>

I can this via the hardening tree unless the sh folks can pick it up?

Thanks!

-Kees

-- 
Kees Cook
