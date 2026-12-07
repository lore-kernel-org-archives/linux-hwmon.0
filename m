Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686143;
	b=mr90m8ipETDcyxKrNr9XdpkpJM52ngz45X5yajn7qMOCdtagNYzVRtQi3W8IfT8PJndS
	 HJRfbZXT86OEEPF/AKmUejOIJYj69cNbLxZtHD7GSwX9TdjOnjE9w913jaZ2alZX8NKG6
	 EF8yGG+EIZwzoLCCrNnrj8KiI+ezJg0di85VccN557s/z4RVhBB9Ne9Mqbcp3YCi4K2p+
	 SvUsm8dUyfUTCrd7Sd5WvV4nPT+JscoQwpD11DuVwfQ8nyolTYoEwvBVakSp+l3gLpqug
	 79RdihfJsmi964g8jjP9FvjIw2hdE7381mzBRXAhX45nIFEGcAdDmLbVtoszynIpRvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686143;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=jpeUG+N236pv4R85CHcm438YIPBFOKZvFS7Sj7usU+g=;
	b=s1ipa654y9zWeiCFP7srRFyk58ZwzdrGZsKyDsNYIzbA0oOjfmmCV7V0Nd9uPLxc2Oe7
	 YzIo5fElnc4S5J30RS0qbuyJcSfDw+tHjNL4s7/xK/oY0GzLs0PMNHmugk25A9HrnWfsu
	 cUwSD5en2OHA1Q2im6YhUgiROUZMyi/CHbG8LzHwHFwNDMO2Wwn5loUYiNQ0nJZbKN8cM
	 AVVZGztkQxPNMt/aJbj5u3kL0IRHFJDlNwqDAkX+EyjjD8XVuhrTPbzyQWJkKswZFVs7R
	 QxI62WzWcYhwHwhUQV0vBVfF4p7Np7qMIP/m6RzGt0RMu7n72Vcm74V3l+op3DF+esg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=iTszmovp;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF89606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 23:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=iTszmovp
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id aeG1xRBMsyb4Yai8kxp94P; Mon, 07 Dec 2026 23:29:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai8jxDR164Qrnai8jxKoth; Mon, 07 Dec 2026 23:29:01 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b17413e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=utsJVfWauTlvaXfUhzYA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jpeUG+N236pv4R85CHcm438YIPBFOKZvFS7Sj7usU+g=; b=iTszmovphyd51RKMeghuNAPotX
	q6py9bFjPzBxfP28p2mP7Pc8bXvF8lQ+wBbnY3ZvCTJ7Jd6BtxSZPikOtFHh8qy8wu2rGvZVPO/Zj
	9+0mUzezuTYUWgUR7+8ysgDyY7tXb6GCZBGNsktl91CwnH9m0isbfqtdWjTSxvqCuGiSQeJ3emC+8
	CT0Yha7XYFmobIIIWdqH6WO9rVc+KA8RujEFjU3nTHHkqMejyB/Dvx4gLRZx93IrE5Aqllt1IcyrG
	+KGbyPeXGDU9aoLyIQ8/tU96lViq5OAZ7wl43N2n5ZGja1ycDN0TDHGuznsvffBA8AaMC7utNh5cB
	ZMfhRK+g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39952 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai8j-00000000PSM-01Mg;
	Tue, 08 Dec 2026 04:59:01 +0530
Date: Mon, 7 Dec 2026 15:29:00 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-hwmon@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] hwmon: (aspeed-g6-pwm-tach) Clamp duty cycle before
 scaling by clk_rate
Message-ID: <0dcae927-2878-4470-86ff-be40e4ac5dbe@roeck-us.net>
References: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai8j-00000000PSM-01Mg
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39952
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 51
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIAFHW6B0NHR2eyERtJ7vErgg03rWLKs1mKxkKNfm1prS/rBFZhKdJ7Ji023OZeSrqxGXDoVpKhVmB/WGOId8DiZhDrt/j+fOaLqLJ+582HJL7zLpO2D
 Wy8heTcoulVtYVa+p7TVkY7hxiI/0w1ufZbVOvwyb/yMk0R5AejP3FNSkxu4w2PunKdj8wjHWbjbAOX/xSD3AxFkMS7uI9JfeA2G8PqsG4UsM5DVlFp1Jmxo

On Sun, Dec 06, 2026 at 07:03:42PM -0600, Weidong Wang wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> aspeed_pwm_apply() limits the period to ULLONG_MAX / clk_rate so that
> the multiplication by clk_rate cannot overflow, but multiplies the
> unclamped duty cycle by clk_rate. For a very long period and duty cycle
> the product wraps and a wrong duty point is programmed instead of 100%.
> 
> Clamp the duty cycle to the limited period before the multiplication.
> 
> Found by a static analysis tool.
> 
> Fixes: 7e1449cd15d1 ("hwmon: (aspeed-g6-pwm-tacho): Support for ASPEED g6 PWM/Fan tach")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Applied.

Thanks,
Guenter
