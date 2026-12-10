Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887124;
	b=pn9Lyolw4UdKIaPtJvIltmuLjMtfQrePQ+t5tYxzeXljw65IUwTxzVBnbS4gy2T7W5S/
	 ItYBjLCzbwSuHqjAbx+JBZn7PFmQ4KE34mrBrBjUTeSucYPSNso0YJXbseRtH28mQOSC0
	 LvU9PZjoV04JyN0uGbI6WHnE+XNggZIy5ixO5ADT3a8GyCsR6EMZ8KG83FlF6U0eiPZQs
	 smA9/xsnJvQFC+n4Ffuo54YFfAJuv/m21paeR8NOvYfW36QUc6u7mqGHp78rQQLEUsj+d
	 woBaTj+TQ9cyyaTPlyT0dpr9r7nIKjp1VcU+s/z3T7+/JGP15O3Nv/3YzYhmZhZqbPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887124;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IOrsGuBlOuzzIbw4qpwkj2txWZQhGiYqjz5bB8tSE6s=;
	b=pw9SCTtoHS3e09zXDFSGyxNeN7Sb3vPW1MdqdDKp7mkp4p9ZhJsGbuVC2s0y7JmqeCGU
	 p6J49CbH3id8dLyKOvCdYG6OIiI7Xk0T4Y0tHG4NcqDqzx/c2qciEsmpJfSXbIB1sFQm5
	 PnTOyKRbCyx7OLJUfxyVcjQPwbbjhBnPQZlQMSPrqkc/WFS486ndoqT+QqZ0g+m+Z0IRJ
	 Vp/xkkluwr2uAYqap5t8J/rDtyxwNWhB4jkz3f1id28vaOAUveEiBh7F8nd4/3Y6Xj7Hr
	 q1iFFJzBdo3UM26F0pkbbV7TTDrQhkp4uqqrQVBllcQpvUbVGOkWArTMnfLg2xpdUcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQQOBpHC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF59606A31A;
	Thu, 10 Dec 2026 07:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQQOBpHC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796887124;
	b=0IAybYVzs7CI4QAsQa0oYCMuJ7KAU8THEMPzZr7HYP+sa0zUl+EGST0mQARlPh6f33KO
	 DkXQ+GkaLWszDVjhBkPC4Zf53E2HZ1yQ74dXht1g52FGg3nd77uTmQNG/63KZ8Ly8vZE/
	 OY1/HzKY/UU29n8hbGxrHecdI8sslYhhPRK73Zd3y4JdBM2dY/l2i92HVIBzynqQ8gXRZ
	 zc9AS9CehY2G8XSgkxKKdyHYXed7Va5xyO6GoLfds0fOTedPYIAmn/5SVlZGuBPxQvlKi
	 vi9Q5nPLMzvyc2ZZvKDQR9rLq3RlvCABSJuyS7j+/tIrwYPAM4Xhpl1gJEjxNgm8S1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887124;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IOrsGuBlOuzzIbw4qpwkj2txWZQhGiYqjz5bB8tSE6s=;
	b=3FnvoQPWMwDgxRz2gIdxTQ7ruNxrZjca/VjIIp4aP4L+x7xXfSfhs/AFh2ZOA8C0mRAO
	 OQL5Uq/nF8JQhc372tQgUx+T4gP2vaBy1/ccIeO10nwInOznrnLWL+dKMib8hWQWCr1lW
	 XeqMlrccTisGPuSHhd3jUoEHGUsrC8jI+9232qqz15BASVz15Wuu3E2XBN3orIUipocje
	 6kQBvPCUebcjtlrOv0Bc3Hq+oNB6oA59nVpGb3X0OTjm7BmDeA5DYAafr1KEtoM+fI1n4
	 a/AfoSliMW86VFDL1ZK/fpdoFgx8JztMXgPhK0UbtT5ITTBRm6PRhVqRnUugvpsAPyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E59F61F0092B;
	Thu, 10 Dec 2026 07:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887124;
	bh=IOrsGuBlOuzzIbw4qpwkj2txWZQhGiYqjz5bB8tSE6s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IQQOBpHCfe3VYr33feLfNqwUinOrnd8LubbvgOccpP8/XKBi7o+yoseWIzF8NWtVf
	 +JYThK1xziHZ/8OTfdbiw1IDgolr7zAhhiJYFJ+mjODFdDB8cJrsYz5OJHgiGIuOtt
	 qwTNs/2I5FJl7WvP0coamrUTXnS2vcHthLSknsCmsbKrOyXg6jfZul8Zr8LSJ8Ed8A
	 p7kDp4Tsgr8fAak3RrSU8ynpznEb5L9U2BiCvEpuG8kEuQjiROlXuoLafiwqpDNVUE
	 NYdjHX5vK/GDGAIPrIMLbLBoEXBbC/RXEKYWzb+HmZikYAO1tpiM5KDMTPAmIOZb/o
	 gM5cUZewsKesg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48CD951E3C;
	Thu, 10 Dec 2026 07:18:43 +0000 (UTC)
From: Cryolitia PukNgae via B4 Relay <devnull+cryolitia.uniontech.com@kernel.org>
Subject: [PATCH 0/2] hwmon: (gpd-fan) Enable Duo board override and update
 documentation
Date: Thu, 10 Dec 2026 15:18:40 +0800
Message-Id: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3fSCFN3EFDPTxMQ0Q2NzE1MloMqCotS0zAqwKdGxEH5xaVJWanI
 JSKtSbS0AjO2OW2cAAAA=
X-Change-ID: 20261210-gpd-ad65aaf13745
To: Cryolitia PukNgae <cryolitia@uniontech.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 Antheas Kapenekakis <lkml@antheas.dev>, 
 Alexei Solcanu <alexei.solcanu@pm.me>, Pei Xiao <xiaopei01@kylinos.cn>, 
 Dom Rodriguez <shymega@shymega.org.uk>, zhanjun@uniontech.com, 
 kernel@uniontech.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796887122; l=847;
 i=cryolitia@uniontech.com; s=20260401; h=from:subject:message-id;
 bh=+FxJHOTAeYeLVfiufg0xALh9hTK0s73E3LG7wdd6Jis=;
 b=/QvuwKbwHlKMnWRSDEWPupXQvh7A062fvllWCHxgDfapqRC+iO7OCQbO/GYCaVB4ReQLrlbbi
 y8zVAgXVtsMANpCFuNld9sALZly+/94uLikju6AW/j3C3es6xBY0fFj
X-Developer-Key: i=cryolitia@uniontech.com; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia@uniontech.com/20260401 with
 auth_id=710
X-Original-From: Cryolitia PukNgae <cryolitia@uniontech.com>
Reply-To: cryolitia@uniontech.com

I've been feeling quite low for a while and have only recently had a
chance to catch up on the development of this driver. Many thanks to
everyone who has contributed in the meantime.

This series makes the existing Duo quirk selectable through
gpd_fan_board and updates the documentation for the GPD Duo and Win 5.

Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>
---
Cryolitia PukNgae (2):
      hwmon: (gpd-fan) Allow forcing the Duo board quirk
      Documentation: hwmon: (gpd-fan) Update Duo and Win 5 documentation

 Documentation/hwmon/gpd-fan.rst | 3 +++
 drivers/hwmon/gpd-fan.c         | 3 ++-
 2 files changed, 5 insertions(+), 1 deletion(-)
---
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
change-id: 20261210-gpd-ad65aaf13745

Best regards,
--  
Cryolitia PukNgae <cryolitia@uniontech.com>


